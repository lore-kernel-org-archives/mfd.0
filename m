Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655073;
	b=GZiWmMovMpKf0x64fq6iz1u2UzEBz61KAEw9xjQjnWehVcWw56xy7bR39dM/TYSnJsGb
	 uKLGzeuCc23QewVyLUVMh8JXQsTICoJ7y9YKAIzhvbjQiYjHknygCMk0MQ432DP4+9Ypy
	 hZmgMtK/bQqwXFOD9H8EwHOk8t1P/pm6tvdlJJtPGgEow14H+JtoTrT53YfaVk4CusbvZ
	 s2Bq9EoXMfJi2h0F0y8hxEMNoGiSHrMZ9srqvfL7rfqNEBvQBVqueRtbJzITJhqa6NIWh
	 4p23wWKa/TdK9xDzlpJs8e6xfo1DlRrfoU0GQYZ193bc4RJ0Dx7VsLYCFHS8f82/Erw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rV8kPCjNbftNM8+hCMeV10pWpDzHM1FLOJkyzPB6zow=;
	b=Ck57RdRB9xDoT6ZTjagW3b4afFO0ychI6Pfh0zUU4llNQQhOGVO/o8EdkkRkEsifxtgP
	 AFpnt7lciVYuBbq2OsZMKSxJqykbny0Nk8powf3RuZDcF/Yqd4ydViGJtBXQIsxHbygTB
	 pfpBR3mpj2xkJkpoRLE5qk+c2JnZfE39DRZoo/SvwJC40dz6HDYlMuaNOXmj2ZV6WVnLe
	 55Voh+qVmxCtBsghIShk64iZtVxU5ATvgJvZj/O8GVMkESEbk3KqFGj44hu/vSh5fjizD
	 PZwM5HhIxEerzx97SN6Mc21Yz0YZsQbvTv9dAka8ui6fNgwUiLi7H0oosCXUQi70yyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUEZjDgl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F656606A338
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 14:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUEZjDgl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D87571F00A11;
	Mon,  7 Dec 2026 14:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655073;
	bh=rV8kPCjNbftNM8+hCMeV10pWpDzHM1FLOJkyzPB6zow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fUEZjDglA1qiAbqqYzZM6EwNBb9APBa6Rpe/WciI5m7kNLsrWI/tc2ORwobl4HGS4
	 cqAHLUITDLG/MQ1FvUxLEDAiqEpudC/DXEpkRrQ9B6hKjUEd5CWmiFH7+bipneNFCk
	 auy+Bqev2dTqe59BzYbHRejcvLQTHJZ5T3n+vLKzQJ+qGidlbjfr8RapUySDbfmkpe
	 zhDN6rzTCwbfO0XmUNuEhfncbDjhkCSyoF4hZ/cGvHwFoGlKjnR+ZmOF6zsU0od1Rn
	 nfmayrFGyxaNoDzKNPM8A7+Qq8v+KOyjnOe4GZYNu+2NVPP1FPehzzpQ/E9l0oRbNf
	 UjJo2qs6ExENg==
Message-ID: <sashiko-outbox-254286@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 00/10] Add the remaining AXP192 PMIC support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TW9sbsOhciBNw6F0w6k=?= <r4nd3l8888@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
References: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:51:12 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 10-patch series:

- Patches 1-4, 6, and 8-10: no issues found.
- Patch 5 ("power: axp20x_battery: Add constant charge current t..."): 1
  potential issue (1 Low)
- Patch 7 ("power: axp20x_battery: Add support for AXP192"): 1 potential
  issue (1 Low)

Detailed reviews have been sent as separate replies to patches 5 and 7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-axp192-v8-=
0-26fc6a4890b4@gmail.com
