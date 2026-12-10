Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916915;
	b=tU/ERTBi5DqqYxU1+mYRJBa/Zy5hlJx8njd3OE1IKvvDCdRAEGF4O7YM+EtF5r/5maY4
	 vR1Zf627rUETi5EtZaCYLiFIwp0RbmvHJA2hV8XcdCNTvw4ZNpaHNA+sOWOENMc08DpuZ
	 qXr4kdlQ4YzooD3upcNjJ2+5ef7Jp2kcffJEI+wghsVAdtIJ41LkOkUad+zssjddJVIGD
	 k+uIPhbX2aCk6Sk7irf16PEMJlae2IHmBkrOTpIvEcvh8kF4knCiHY5mKIwvyMzC3XFto
	 RsyyTAdfAnevWPTu9kVDe/KKPLGWxkUog55YFZQvSz4/pIDcgg298QPtimV4zeX3mow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916915;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1Bp5BTNqd4F77uHBQnDrmAASVhKlBTkv1P4bNx50d4Q=;
	b=inNZ0+Y0jkoaJXk0pwirTaxXSxO8miaLfGReqfb7vSpAWwGxQQAvuiKt068LcIjIxdux
	 wMNKbvM3IixA6nMAGpkgo9p0EAq/CAfmYllElx7XFUaqK2FPlN/7m8Cyqq670EFsW4MtU
	 cBcHNN0u9FGGmM3RbLP+vRajN8Xs9nZZIh3aSQwwm1IoFhvoAM9UTUKscE70tIzVgfp8U
	 itNqi5DFNPqORVcAVHW7KehhBq2gn3n4n7U0YTYV4QXTC3PTnu0W/aDJ7xvSRnf2/gq4p
	 s+QBZp6jO9MgrBVgNKfzd2N0vBVBRe2qWW9rXo6NUHbYU1go4Mf62CEq/d734R32ZoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXa6ZVOM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196D1606A33C
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 15:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXa6ZVOM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5E341F00A04;
	Thu, 10 Dec 2026 15:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916914;
	bh=1Bp5BTNqd4F77uHBQnDrmAASVhKlBTkv1P4bNx50d4Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LXa6ZVOMhboH9ldiLpRk6ugCRfQD8fVLStPX50les+/SM9NtZC2HMvOkzFsFQPyNi
	 s9/Hl0PQURzwFp/mjH/ytD8/7QKEYkIKNvW4dJgKl7H3M1ZjnnFyFt2/ZuHFM0m/VK
	 IpnNBcxDSrUxpE8ZEyDidxL87+48jWCBgxR9NX+2N/as0Akjlw+9HKgG7sFF6Iz7Zd
	 lVpDc9Db/G5pgifZqBaZkqpux63iFHM+2ASSEqOG7j/EVyYFbM524SjTZkOl6Y8el6
	 7B3qZWzikBYGfCov/uCZlZEFF23YiO9KP/bs+A7VIQheiSqsznhEkVFpe3KTdc3Qb3
	 cl7SF46MAki2Q==
Message-ID: <sashiko-outbox-261476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/8] mfd: bq257xx: Add support for the Southchip
 SC8886S
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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
Date: Thu, 10 Dec 2026 15:35:14 +0000

Sashiko has reviewed this 8-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210150003.8539=
55-1-jerrysteve1101@gmail.com
