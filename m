Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528508;
	b=wvc9ln8LkxgoPeg0SG/X3fnFRUMSFsTutXM83hw/V2F4VLzkUYf9FcqccavVWJ74YkFS
	 0xXgvsliLPltt6idaqd+w6tKeI0fpn6khOU6dc+2QUMV1bl/aR1STKvKE2EisLNqIUXk4
	 uqPgGnXjRxOARiUR9kfys8gPYKcUG4GQn2H5TP3qW8nUgbYQDiUtNrXXU3k0cL5cuByHX
	 gF1wN/7h4TZWs/biYZWvmvgb2q1UkjfZ2a9U6tG3JvNce5HigWTv8CC6b9Mmm4RMdbAUW
	 DBuP4glfMPpV6OKPrQFcal+TWMVa2c9B21TqsSSNDPGttgdZio4KvZ+1PsBVOSXNIXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A9kx1XnJAkz+AllIT9gOMnpwncddRgxnnzUhamAvrcQ=;
	b=kPIxWNBvOCZT0aubYOo90BlTEyLSu+KlsHAyjuu/s5QUI0sS1kP5mqKgcLrAqXqxcZVU
	 w6j/fhD18lmf+QvIVZDGBYDrDhF66oEwUDemoZA7CeoWB5bW2ArELFIW1XAWRG2dKs+9B
	 nkyXjD3LaYfywMrLZa18J+Yrhid7PfdoLDsDPJLILn+lVaY2uHKNT3BXqKfPn2Ni4w0rz
	 jVeSMXklk6IsVdiEyZwa36UWGY3jfhpNBws+u95lvF9hb19YwExzpzltymJ+c1wNvX+Rj
	 jjA6/Cp1A5edkXZb24Uz+iguMzsSN7nEfM7Mf1l2cq9dUkiUzAqbKt/rBiyMGPvumdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a249RJOu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADFC606A335
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 07:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a249RJOu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A51F1F000D9;
	Tue, 29 Dec 2026 07:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798528508;
	bh=A9kx1XnJAkz+AllIT9gOMnpwncddRgxnnzUhamAvrcQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a249RJOu2yed/NYpNb+hP3AD8T0n8xzhDPu2WyxXBjX6HXlVbqlq/wy4nhOZeL1nf
	 HkkXQIsehazmCIGNX80vJg6FvP6+vNeSGS0T7HulYa7ahMdCIWVFHR0bcOVZvkV1ME
	 OdG0UZF0bbtk5LWMB5R9ukS6p0e4pU9gK+NM0zGWPHDFIwP5kCHinvpVB2xIBuXSTC
	 IlghtwIr7588m/yBog6loxjGVrzUxRurV6cb0zBHRVMZ0qL8H+kNRCjmrF6ndtkYMt
	 lFMncdwi83yOJjppprioRv1epD6ZbymkU6Gt5DiCDdUU6MwMYcPwGZayRn0j+1rPo1
	 adi3whb3lW3Bw==
Message-ID: <sashiko-outbox-291238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 0/3] Fix poweroff restarting the board on
 Firefly-RK3399
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yaozhong Li" <yaozhonguwl@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261229070025.647-1-yaozhonguwl@gmail.com>
References: <20261229070025.647-1-yaozhonguwl@gmail.com>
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
Date: Tue, 29 Dec 2026 07:15:07 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229070025.647-=
1-yaozhonguwl@gmail.com
