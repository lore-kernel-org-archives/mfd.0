Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744510;
	b=uhC+Ni3mGvcBwyHdCeSJJ7Y2QzWO2FkxqD+6K8cPmtlxNd4QZ6Gsoxvlf+FtdWyIFsgz
	 2F49z5qCcmfUuvRcLFdNERmn1J2CVrUQ3lyPDcVT9SeKw/EWFocSZEsQmDnr3MlfmbxiY
	 p1lNu7/3fgUm0tpFMAeQ8Q4cficbjHCmYP7jV8Uk1vPnVInhGV5KwQM0KqH8tzSgXSkAD
	 GvEKOekTRgj10zQ2HLUM5kWDzcDq5rzziBrqi1h7TgW/NceYiidWYs9wvq+49Wg3lLmlM
	 Kgy39a+FIFIHTS/5MokGTAkJEoLCjiYFSma7cYo7G+q2XEAbaYRUFaBOhIT72JUrebQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744510;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JFOMkS0zKPU7iVcIlqMKRhXZAWDbDXD77EZ9qhSv8Ic=;
	b=e+6C09Oq7CTJ/otnTLKbvsbWXpI9xNU8X/GyqtB5lBwiAOobsSyzdVm/046Kc/Alwr/1
	 R3JifF5B09vowI5LA0AfczUWsKHENhKq/L01rflTLLW8X3UYPAofgKvEX4BkiFLQQpdqU
	 olLxwr2g38GhLFMd6GT1+IpjJrIN8+x222Ooq7i0kXNGAB4JN/LsDz79SGE57ITRXnXO6
	 1h8amd0bAlIgCHgz1I4Lc5U0KTyNrO7TVKORoBY2OLN6hkk/tibvocG+sNPr1e5aY5JYd
	 pZbt52gEEHTn3FgXA8Rdwt49CSqqI9k6PVSNSR38gYacL5JcU/jS98pFHO262aPJV9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNDhJUgF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A01606A32D;
	Tue,  8 Dec 2026 15:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNDhJUgF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CE921F00A12;
	Tue,  8 Dec 2026 15:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744509;
	bh=JFOMkS0zKPU7iVcIlqMKRhXZAWDbDXD77EZ9qhSv8Ic=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SNDhJUgF9nBhh2lJ4iWSH9ouMpkTrEA66e8U+xLixHt7ZXYlj0nYXRSj2nPaL1q9L
	 QkQmtcKsFpAOZZAPGjMJyUHQyb68aM+bgpp3xkcnxuMRuiS+1otcnNnEUKI5gx0qGv
	 J/8bD4uu2sR/tSWiHvfdB3hPKocnLlTOHJBSEe3h1sR5g/QFQMZz8Va8akEncIiNJF
	 R8udkxkosPx5M6nW1ktiPbiqZV3+eSfQPXfBThMCMyStkciGYHTjqJQEe1nOxK/BWJ
	 bYeKBhPZPLKd0Rgwt4SQSt5HTbNLrUmm+w+ehS02Ur47n/ZpXSrACDIygTq+vGRgg7
	 j+c9ajA66lEXg==
Message-ID: <sashiko-outbox-256927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/8] regulator: bq257xx: Add platform device ID table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261208150146.591931-9-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
 <20261208150146.591931-9-jerrysteve1101@gmail.com>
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
Date: Tue, 08 Dec 2026 15:41:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] regulator: bq257xx: missing Fixes trailer for module autoloading
  fix
--

commit 4bd00eb97ba14d849a936d7ede0f790c9feead3e
Author: Jun Yan <jerrysteve1101@gmail.com>

> regulator: bq257xx: Add platform device ID table
>
> The bq257xx MFD core registers the regulator sub-device as a platform
> device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
> modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
> the driver is auto-loaded when the parent MFD device probes.
>
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>

[Severity: Low]
This fixes module auto-loading for the bq257xx-regulator driver when built
as a module.  Should this include:

  Fixes: 981dd162b635 ("regulator: bq257xx: Add bq257xx boost regulator dri=
ver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208150146.5919=
31-1-jerrysteve1101@gmail.com?part=3D8
