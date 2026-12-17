Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505744;
	b=1PQiKm491oR414OvUsnMVtVs7JJd87sU03Fvqn9ISQZgil12Qam6EbNk334bgQxkDYX/
	 awCzdIzmLYDRo+VscDwnHUKPlEyI11we2eAh7sBGf2k53crsq78fASR9vvy/4NfYZTqEW
	 hzoeb4H303v/D18x1YkUgG8ISgImUYOqKU9r7ZUkNbVl5Jcz0SElroQFuopeJoc5b8iXu
	 OqeFCjCrCxG3AOM7ttkNJq4banJstUNacXrBsfCMVceiy6wfYOV/v0z/jnp/53OqNuImu
	 K7iWmAUj+TBux06aPyJjH1Cvwc/44e0ULXMrf3zg2S1Bdg5FSlgeXVV40oroO1kPOQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505744;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eXOLhIWyEJ46sGzCRy8zdxDICJ05Ob/SrHxC4+aRSmk=;
	b=pXHIGhzgHyJeVaIEYXZljKGNCQoc70ALAkt4dVMNg9zvw3YJxtWEbmmU163HbNR0/DOH
	 MGz6wok//PdCCU1C6R9SPuijaoyjwYUJL04iJcOjYeO1jLha9/XW0rqd8q8sL8HxZJY4B
	 T5LL2kNaGCMRU/vODVhXYYPzgzrRQ6x1s/IJ38nhrV7mYcZJFbWXwIx9gCztNc/T4lr0E
	 BIMMbcYAl9dEkwSZLgCox8ZPNrhUBC5UV2INSlVzvZloi7bzZYNR4dzF0peymRfssVxDs
	 hxEdZkwOBW/+bA0xVrfhPYK3Y4UI9hEJjjeduo4GM5ASPwHo8t9BoZSeb0xob1YDgbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IalpWpjm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04FBE606A31D
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 11:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IalpWpjm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8D0B1F01568;
	Thu, 17 Dec 2026 11:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797505743;
	bh=eXOLhIWyEJ46sGzCRy8zdxDICJ05Ob/SrHxC4+aRSmk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IalpWpjmbezCKnmmozORF3frMsRqMpi+UtYKcDPDpgV7ERyQMu0SMO6qvHm9KS3Fc
	 /heEpp/s1rvAa0rvPXAOuMUlY9bI2/4PHoa6xQyr0p7xmfKHypGiBwc2V2jwiRsGSz
	 adxcUWd4pQok3yNIOvlh5GLhfaje+nkoBiUKVQFcLoj6kMBi8+4DelEL9n4f6u1BTe
	 WYQOTdYyxgnzmCPYbgYINpgH6ifdDYcGFliDC0e/DX0Tug7lc2QgD65omeH3iFNFmJ
	 sDDdUL3fGHZceUkuCOrrp0TULlPWt9TLN9xJYcsbR6Jl7fMGG9RFOPcHE4kQTXY7ky
	 zB+fnI4KAVYdQ==
Message-ID: <sashiko-outbox-275104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] mfd: sec: regmap cache fixes for s2mpg1x
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
References: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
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
Date: Thu, 17 Dec 2026 11:09:03 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-sec-acpm-f=
ixes-v3-0-4eb28709fbfa@linaro.org
