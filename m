Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622710;
	b=C3BEwDj6wu4PFx4nHX1q5pr4td9kEYMwSjVEgie0PaNPGAS1EM0ZsFZhedxmuJw1At3j
	 SsnXo9jUEajjRZpRdjwIWJvngPsCSrBv6zXZX9Qk2jKfkxr6AhEZULORqEzzX0fOSQ4Bw
	 tq8puFjsoh+hZFL6d1GLjsZtOaRx+/N777nAoMTNgykJqh/IoH85mo3UKZW3lUSfmgdl+
	 chAip+2VrB8V9kNciZUgTDsaEmc2cRiax1RzShdnFkpys9/o2+Vq5StcmiveySHjcgQKG
	 omQ+RurphGgCFuG8llyrjr41gJsP7qUHvSESnWZfog8UAg7mxWHtdn+zm5K0Dmu2H3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622710;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O7O9Hzbx8Arb5bZ22oS4Z15PRzuuwRQwYZDx31K6Z4M=;
	b=0cutkor6TwlyWq7x6qPtK9u4KKjv/SaD6YHuM5W2xpUpiHIk/dC7coHbBV6fSDNZno8q
	 eevz2/98boodW2r7PC90R8LSCE6Cox0FqkAqQNKGKFsrrHn6G8x3DAFrmTWKNtrrrvNOl
	 AT6B7+ERQpgV+KlsqclrZCU/lWWpGowmYvF3xsiNxb/XQDYviSUa6uSBUaEwhgVu2NPv3
	 tnwCPHN1ID207fjOHMhDaTTbT3bliPLJ2ihi8aCWkoxvQFy/m01wQju/QYYzYZgKEFgVi
	 OmC5vScD4NPsGuJvn/mEghkC/qdPMayo/DVv/Vgkmn4/5TuDjOdJxI/3cEqagIn2dyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jgtwkLX0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148EC606A31F
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jgtwkLX0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C2561F000D9;
	Wed, 30 Dec 2026 09:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622709;
	bh=O7O9Hzbx8Arb5bZ22oS4Z15PRzuuwRQwYZDx31K6Z4M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jgtwkLX0uqSNU5rLEU4gdRjz7HPW/OP9t5JF9FZDdJdN43P42Z+37e+ArdUXphOwv
	 8YzGrMx/nnxufRaeEC8fKTUO3Uo7nlZtxcadihtvTI92J3BuBBx7Y3f50nqdFphWak
	 6PxQoFSqKiVC3AtKTnhdrRYz/ccYlJTmP3sjJDpsKksfqNYaidPBPE9fHtnwMQh8oP
	 sQ7cjVNmqECRloXR9yR9OWV691Imgn7D5y58feXbd2yazBS2cqvBVIcIgxjhoC1PBL
	 dGxfwFYeFzaE0MvaGKbq8GMP6CwwHNTP1DXvO4y2aWURbVN1GH5LvAzMQ7jyuahtqi
	 KovYA1eLl3IMA==
Message-ID: <sashiko-outbox-292588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 0/8] mfd: qcom-pm8008: Add support for PM8010 over
 I2C
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kamal Wadhwa" <kamal.wadhwa@oss.qualcomm.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
References: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 09:25:09 +0000

Sashiko has reviewed this 8-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-pm8010_i2c=
_support-v11-0-39427d57d98d@oss.qualcomm.com
