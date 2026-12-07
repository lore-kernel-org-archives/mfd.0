Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673849;
	b=r3e1Cvevc0bMTc+kZpvObDThX0XQF7FaFWtcnJuNfJSprBO5gOHdhT84wDJ5Dv/OI7oj
	 Dm7WANVwPZYq+pX8ZGsAT0Gal7RaqzoX9GxralcAVUdftIVsoZvbLnI8aMqk3GujU87mn
	 mgu4KlFQJOERMVqTZlt6CAJktCHwKnk0Zb4AOTQkJITpTaA6x7FvkgfaZtxFK3e8pSJM3
	 sd2Vk5+20WR5yVf/+V4R4nfOOTmEmzKUcF+sD4701CfptFUSZ+4Iveui/wNitRmE7dQrY
	 Yy5J6QPzVsw5dlMbYnrSn+9a4IrJX9yEH1tw1xF3FDFtNStLO5QIPYvfoRoDOVM5grA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673849;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Gacjhphx6qHrVPrvkcMtdOwMMa5OfingJsGzZf8A2vU=;
	b=0deHNcjS+zlchOX/K9Pp8+M+BLhnpNBrs0D677nsbdkKyggfaMEsE0ZyCN7Zlj089elQ
	 ZiC5CGfE7nTLsUfDf4DePj5xViV0SNWvj2fDV4TG2rdZHfKdBy9kO6srtCka66rop9p5O
	 u6fM37t3GT81mZXkksgw1QD662WD0KOIpfml1BsTtO1mKfH9xllalUvKiuKQwZsfZpsAc
	 TUdXn3zEt4wLbB4wlpJSRUr4A2K2aJFRX2ih/r5Bg+eCyBuBnJMO8yn5zXh2OskgvR5LB
	 K1n+RALf7BrbkNMRoy50SvMSXAEEy/Hw5XSpBPjLjiON/7Z11tk0VntLg6V3nc3MTHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmGjuWIk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7745A606A333
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 20:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmGjuWIk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34A741F00A04;
	Mon,  7 Dec 2026 20:04:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673849;
	bh=Gacjhphx6qHrVPrvkcMtdOwMMa5OfingJsGzZf8A2vU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EmGjuWIkC3lplGuWFKdcDEs48pDaeSaI4J2mBZfgD56FyUXjgL8Crl+Hi16ChUbTZ
	 my8l7GP2m/h0e9uIGw9UaJGmmt03SVGiLkxDlIfmXBQMCTN1eoyX1QEKY5sNo+GnW4
	 ZrRKI0DJCGYIs6qxVxGmskxz7FLAeg9lP2aEQllSmrjnqhHMh8jno3wx1keFPsqk72
	 9VXaaUoK8n1Kn7Jwj5GG577am9Kuxuq/NEpLux+YQzNvWyIroxj0Y9NA9LL0QdKsDi
	 rHhA2/qk57O8NJqaBZX21Kl15I88VLR+IQZel5DC9R8sAD71WnU8Du3DPZQSAbBav8
	 9vGF4asihQ4WQ==
Message-ID: <sashiko-outbox-254966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 00/11] Congatec Board Controller: Add storage devices
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFJpY2hhcmQgKGNvbmdhdGVjIEdtYkgp?= <thomas.richard@bootlin.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
References: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:04:08 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 11-patch series:

- Patches 1-5 and 7-10: no issues found.
- Patch 6 ("mfd: cgbc: Use PLATFORM_DEVID_AUTO for child device..."): 1
  potential issue (1 Medium)
- Patch 11 ("i2c: cgbc: Fetch the status of a write transfer"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 6 and 11.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-cgbc-i2c-s=
torage-devices-support-v9-0-4fa27a0815d3@bootlin.com
