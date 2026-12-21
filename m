Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860411;
	b=X5Wt8AhZ09oly3lZ22cfDux6t1SlDyWJeaXlYW1ElKaMhDRAink58wQ4LhK2OqdYLk10
	 aDb5JVW9IygKhjVomIp5REdXmcHFyRuwI3xR0uPSQfI8rVRsx14cR9YJj7lvgnAma0ThS
	 zskeRVNRIhv6LdapwSdt7RHEAR2ken+9denGUY5cQ4o6eL9Q/GPExZbDtDchaUBYhcd1L
	 sklc/sHPTlAkZrEOM7K17jw/jKeJSTQg7h3hf0WfVvLh3PZfIDVgHBdxsyLAS7wfbjXhh
	 KI55TMXe2NwNH3tjRFea5LfJcuwCoC7+rAd82ktyhg/aiazahLt2AQdLbdNr74nQTPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860411;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IS1nSDFXyHVsrp0/7vzxDrDvilj2ldLZJhjZDS4PsOg=;
	b=RlbaRu6Egt16IGyNtySR/5M4CalVNz5a3EnGJIWKTLssy02YF6wghikHHc2wqazRCCPD
	 3g3xlYTxAlnln7frKcjduagp33Thw4azcZF11sBhE8h3Cy4tK5DPAlCxjxVtlAVardZG5
	 qybk1ONOiWWL0anPcfRUsAFsDiPW4dih5L9zlhYNmG1p0kluVbP5F3bhfwjyhrKp7clef
	 jX2zmk1iEIpS3dx5WhG++hRqXmzfYhnYvFf64HEhlr8VHZBEAF68UJi5909f0cyoP9aQ4
	 e2SMUkWQlam+gpEKRSev91Bd6EgxRGJELKRtfpWHwX7CrWEAbrxAZG58HZDwC7o89Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5WUYn1i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E031606A336
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 13:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5WUYn1i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0AB01F000D9;
	Mon, 21 Dec 2026 13:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860410;
	bh=IS1nSDFXyHVsrp0/7vzxDrDvilj2ldLZJhjZDS4PsOg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q5WUYn1ioGJZLDwLQx3MXIlT6wORcSMzuErJUybogJ/CxA3Y/rEohu645FMlim3Jz
	 WbF7xA05CX+z2TtYlBYf4YjSCmGhVFCjwlPckp9GixaloFWkfL2OBqKef2mXLQtgHV
	 ofpDmvxcm/p9FY63hXiQn4xUty1lsdbGMzlUHPXROuxcMsdtXy+oV/15u2JdyEoP/x
	 MUOpKt5pwq8i8O0TlPYE7g0IqaS698gibo2Fv1qDXH0nyEpLcPX7XgncRi37l18zB9
	 xF1efdfXVcwL6N4ocN6BbqFyl4olTFYh8Q72mlchg7YAsoM/WS8czNax4kjOwBB8Kk
	 DeEOAisuwxLVA==
Message-ID: <sashiko-outbox-281725@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] power: supply: Add Maxim MAX77843 wired charger
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261221-power-supply-max77843-charger-v3-0-eb4a87daa112@gmail.com>
References: <20261221-power-supply-max77843-charger-v3-0-eb4a87daa112@gmail.com>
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
Date: Mon, 21 Dec 2026 13:40:10 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("power: supply: max77843: Report wired charger state"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-power-supp=
ly-max77843-charger-v3-0-eb4a87daa112@gmail.com
