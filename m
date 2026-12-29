Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548644;
	b=V061XZzBp7mHr6iO9vF70DqmF3MAypGmPlomJ1M3pLREClv9vcdTSTsv1RpEE/6pTRZ/
	 /c5zMXCvs3FMo8Ycb6b6BfNa8y23K0IC6DQin+84pm6ObFokWJNezC+huh2HKVo1wGWpL
	 5S4GCvBjpO2EU8RKmEc1VgVwagrYNmtfTRsBU5INVUakWmBMm33ERum4eJm2b11pW1H0H
	 EuJRnso+l+CwryLIH3J1O+lXNasHkGAI1qWiTtEqs/Iw4gnt62oPblHTHmVOL5nxvMRvs
	 xNlItJ+Nullf3xee3uh5pfFjnedNbdYT2h9WesMTlaIAt1xXslfwqO/vy4po0LiF2/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a3mDGxf4tLONq8myotYwteMga37Vg79TJvUC2IHVydI=;
	b=TY3zzdcPoLd4nHUz41h08zfDUTEjvf1DgGjeTe+y8C9jB0hHyEPdlRbvIit9tkFjT6F+
	 1LKMjWc8zvFbJicvAwc8OLsYJotTbegwC+1kJFk4oBeOxbmC6mVifaSYC1TtpuEaJUZrS
	 01UKTjbVdNOadAO6PMec6eiMWkhuy7G4OLT+NTS0UBp0tzQQL1j3vj/Bhtf7zl89Bj1/z
	 o2bOfoMkiZkAwsROLNzrrOnF4nrxb7Z4aHQAgpYWJZBOrQcnDgm1FyBnOve/0X/KgtX+j
	 Ydw/mB2SStUJr7e48m67CC7gzumJPhMr3ldJaYw3d9m49ALTd/3Lodx1mIqbB69RK4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lXvJrp9c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5160606A31F
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lXvJrp9c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 722171F000D9;
	Tue, 29 Dec 2026 12:50:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548644;
	bh=a3mDGxf4tLONq8myotYwteMga37Vg79TJvUC2IHVydI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lXvJrp9cpsMu6jiFu80BX1ZePHuKuo0qGZeG3wd6tByP+mBQW/L0qv46AZJ4xNyyg
	 uLnuZNylIu3Zvbg9Cq7nK2waGwVFsP0YtP5fY+dwkR5G5O0E6Uv2f4WB78EnH89ehN
	 ULFZgn0rT3ignP0VAMJxf/n3TMngUgyNG0BVLopDCzNyZPIj/5ISW5rrxC0qsa1UOn
	 iueLi3xstvU74JoQM3r0tJPYzQ9UxOuuL1YGVJMpYm3AdT780Kca4L4A9R9ceDFgod
	 LDngENhMbxkjPas2o6n0tX1SOdt2ALhKdQI0ctpJEm0YZppOW8glajcq9BYCXcn6/b
	 YFT2kEIO3q7/w==
Message-ID: <sashiko-outbox-291539@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 0/8] mfd: qcom-pm8008: Add support for PM8010 over
 I2C
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kamal Wadhwa" <kamal.wadhwa@oss.qualcomm.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 12:50:44 +0000

Sashiko has reviewed this 8-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-pm8010_i2c=
_support-v10-0-8aa52effc7c0@oss.qualcomm.com
