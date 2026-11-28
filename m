Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893074;
	b=y6JTIcrZqoAusnalyaKw28e/MygRsJ/zwyldWtRZSNvP3iDQ7uU+DVOkKimYX5Yy0t3n
	 lDSbf+vNnBSBS4NbPj/GsTcGbXATlG1CXrqxQZ6/lOZs7rjXWZRH3CcRnbopQ0SAQnCMV
	 ++AVgz8sKrMXc8yiBpBPCSwJL//odPBdGrFJRFEQXS/cS+nc3/fOj4oFk0c6bP9Qj7ulm
	 2gpklSW+buEVpujYi26AGVtxduVYPB8Rt6VPagBIT9Tl7QJ1t6cgFxLpHfuRyL+4F8058
	 dxo1InmseESgivHVDmtsYIvnc1mDj48aYiq2teBsPxnq2ZH4AX5lWhAwEaAk97dPk3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893074;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9xFLddhGvbY25E1rCr9AZfUA19n7ZrwV8QNMl/qK54c=;
	b=1XA36/dppOqNfP5B5oS4+8Yl9zb3YCtK9su8c9HQ66lsAySRGPS1AlHedGu6PFoMFUk0
	 3aJ9dCCs9iOloiIwPM1x//ga/B3z8RcGieHcm+gV4eDBa3gs+ZsLe4HS8dPeRkl19qeeY
	 nH9iooW1w+W5HK6o1x8AZSPHeqKL5MZghFsxJJx37MyOj8Pl5iSIJJ3H7iRKgJTMJMMrD
	 v6MZbRuPcKU1+FCMxLRaDDCm7NyItqYKj7LS9dw7+Th8CknEsN6Qw3XQOf1kW6j55Ire6
	 QNpf4bn+jUUaO4EUS6sagnrL7IJdOXLHeRxVa0K0g80JETGsrujBU8hMopyXCg/rlSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bto2EOox;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AB9606A31C
	for <mfd@lists.linux.dev>; Sat, 28 Nov 2026 19:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bto2EOox
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9FDC1F00893;
	Sat, 28 Nov 2026 19:11:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795893074;
	bh=9xFLddhGvbY25E1rCr9AZfUA19n7ZrwV8QNMl/qK54c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bto2EOoxWnE1ufS3O7R0suzHXhDgfeNKLGaeqdtlJWCwSRoLwh9MLw6hP+HXpH5Ro
	 Xy+co9INe9AD0yzq9ymfI57HDqMXPa7saAlIvxWDFTRZdRYHQL9nnZAcCQReSNCeix
	 foDiZG5EDNgZp0g/QnPJuuF/6ziKSYdzsykpx7yswbU1FXFY6zsw/Gial5UEZbKHbR
	 ckyF59/RGQkCBDJJo3s7wNXPS+6yG2pnOeZr7MSXKYGII0zMz2/xy83NmTPCcDEoqp
	 Gz/VQSsvLZ4R7Vo7ZpIvjEWqVQktXIN6EXs8s/aoebsy5XHplcgs6vBhrXg76oGDK0
	 UHPNPStTN8p1w==
Message-ID: <sashiko-outbox-238986@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] mfd: syscon: Give each syscon its own lockdep
 class
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arun Iyengar" <aiyengar1990@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261128-syscon-lockdep-v3-0-2c786aa075bf@gmail.com>
References: <20261128-syscon-lockdep-v3-0-2c786aa075bf@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 19:11:13 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-syscon-loc=
kdep-v3-0-2c786aa075bf@gmail.com
