Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154804;
	b=qj4Ar21/irCF40sGJRXC978qvGHB7PVqBtve9yfBI6aPxQJvSkcGAJZBFY7gRWX4pksm
	 MKdsoHivfnWt7nJdKHUTfTiciV9lptK0mXDSb7yVJcyF4opzXRT9yRHAwd+oeUJhj1zU0
	 nwkbVYZLPhH0Oab6SWpC2kCd0FWToUlLdWSVMsTHH6qy4jyhwqP/H7fErtWzrlSA6dMEI
	 9hMGVfhy5nzt7WGZKAP09h/NyxIr3m3v4AadyN3vaO/ja0kHqK71PqGhnn/N0Sg98bClu
	 bSMD5PL9Ank5gH/TXMhuPvu2LQAQeoJe2z/FUAdr2VZdTXwc9j+qreFPzrT5fhlwvOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154804;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SetRMsWrZ9kTyfWqCoYyOvDesKZ4i1x2KRSWf4+8rsc=;
	b=iBdjS7rFCDbcqwqjyIQ8C/q5xtNbHD/Moc9zYePX54cuDeNWSqiDRC87887KcCOj8hkz
	 i4gzPgGfx4qksNZnWUENKZTJPUxfFTwNCLbxEBfjZgxJmlBum9Vo0G5OLbAovrr9JYGfy
	 e1fNh9znJklj0325Fyefms3TDx5L9gL27CxLmZ7nrrrK6+KsWZMGrg5HfLadv2RaP6z8S
	 Rpd5gowoC+zm0SGh8HjVV09+Ci5B7ZH90oI9Dj6OrYIfVQfJd1B4oZikhv8vEnRM6ZI6x
	 2PEZu2Qvj+qGpzHGb3pwTSeKhcWUz1KyExBoVJt1pW+jrEphjDZnu62EpgEDcusB32g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m805qkLx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C4A606A32E
	for <mfd@lists.linux.dev>; Tue,  1 Dec 2026 19:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m805qkLx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1711B1F00897;
	Tue,  1 Dec 2026 19:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154804;
	bh=SetRMsWrZ9kTyfWqCoYyOvDesKZ4i1x2KRSWf4+8rsc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m805qkLxbjyuZvsW/dD9jbFV7GSKmc0WBVHQ7wzzRZdrYBruL5heFMRfySfeEEE+f
	 pF0udnPgwVFCBKwOhdOI1LLWeXOJSrLlcJqTomDqBe9rPuV5Tevccq2BB784gzBZvW
	 2o4SoetqeJtCAInfeZ6LsHYJOgWLxkNovLp15dMCI3KdY0Jkd6PsL86L2a218iSAdp
	 uR9gerDPaR7j090jEnmovBJNFViKovUZIE09dIgDQy8fLAE37pLxGOg8Dye/Yt8Ytb
	 4Et1QQKfPsQl6aPZokb3tYSPxa43oyi6Lq4zd4IoVUpf5pKJJ7ChLICcvJnpY8S84s
	 0wxxJxNhsTl4w==
Message-ID: <sashiko-outbox-244132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] pwm: airoha: add AN7589 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "John Crispin" <john@phrozen.org>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261201194434.3132187-1-john@phrozen.org>
References: <20261201194434.3132187-1-john@phrozen.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 19:53:23 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("mfd: add Airoha GPIO system controller driver"): 3 potential
  issues (3 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201194434.3132=
187-1-john@phrozen.org
