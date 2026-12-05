Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472193;
	b=0D5o4ynDDiA5KTYmrsxBiVECnnc1pQyW0nyHl4xLQJ/9EFXXSlJsjWgzeDn4EQKCs9tk
	 0RmmSZjkCkCNAscnbXH02uPpWb4gcDFLq5gBc9VeCU1qUX9GOfdwIplB5zFrIVgk5PP9E
	 WQdrkW24n1xJ8MyxoNH8zxjbA7BBJvJmb6eUSufRH0cJYCWE1OX7aRzD4ulvSUXz1nyYL
	 oQm46V6PTa25H6q9pFSAzabUG9FGlLyBMhAmVzzXDpArVw8lswmgyUrDu5WMwdpNO29Kw
	 INgL4Uqa6+4jlH5CRf0vi32AANCSZoQQwDn8xHPL1aBPzTO5OmEeTzHEinbAxMgQQUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472193;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=akSxzKCK+PBL3GsnnKuhMGaKrgyqRix7CeuStZ8cfcg=;
	b=U1FNhnw7QiZLFtVSHAVejk9/LgmyOb6fn5m3BBveAoVz2nD1JZW14/5ELlmgZHqEDgBA
	 ETHolSFnZdGD4XFwJ343XND1YYBKAalWPWpq2y1cjVz31ISmVFAUKDVxnjLkeWs9dGAQM
	 J4eAbp4ZYuK7gzgTP2E7gCuhTLjLBNLO7XpfdjdfilFbVgo1mnnxIepiwksblOcFYoR+F
	 /mAB5Y+S7D8XGPkx29DbxSLgaY3FR04C4VnwXVbYRiCJBiXGZkXGafzPATksq8FS0vb4K
	 eLOo6n//YvxO3SF1s1yOw0p2rGT2uprvy5eWh8D/3XpfBIPTU6TgsQ7PIzwkJjpAjWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O6/J+Yo4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BDF606A322
	for <mfd@lists.linux.dev>; Sat,  5 Dec 2026 12:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6/J+Yo4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 380951F00A07;
	Sat,  5 Dec 2026 12:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796472192;
	bh=akSxzKCK+PBL3GsnnKuhMGaKrgyqRix7CeuStZ8cfcg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O6/J+Yo4XYVUIMzlnNdTUmxe0p84P6eIlxcdcH+wHDLRLbtFH25FsGfdwZoOZOxHQ
	 gVQgL6ZzRytC0Woy+jPbGqic1f04ldwdbyrgzpCXD6Q6XgE5Al8fpfwqhXJu0Lc4wI
	 qcyDmcOkyQd+IoYU0CCpsApisKKS4JV7ZsAOkOV0O2Pd8RLbfoiU0x73U4gp6Zp0dQ
	 iUJ+n+GhnoVVbFj/ceY12ubQhBDp3OVZW+rlt7rhJSEJO0HicU86OepqRVGkJ3C7No
	 WNB1lVDE+t/A3mmTwQZ3YWj0Hha+FSXldnWCIBxZqGyKEFhDuL2tbHFVMoTTnOJeic
	 mz1+kFJv5s0mA==
Message-ID: <sashiko-outbox-251485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/5] mfd: ocelot: Support the LAN9645x switch family
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SmVucyBFbWlsIFNjaHVseiDDmHN0ZXJnYWFyZA==?= <jensemil.schulzostergaard@microchip.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
References: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 12:03:11 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 5-patch series:

- Patches 1-3 and 5: no issues found.
- Patch 4 ("mfd: ocelot: Add support for the LAN9645x switch family"): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-mfd-ocelot=
-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com
