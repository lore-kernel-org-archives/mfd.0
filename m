Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511752;
	b=0+g87IRVr/6ZxbK1bu/f1IFu3A5owLJl/l/bG0zV1ByuiVQ+eLmxMjoKDUrsdpep0Hfl
	 bes+xx6XcXLEnvLLo7ZJULQ0HwnzSqyJUfGxO4ngup5tu0u8sQjmJuvBsnMig6UWrQezt
	 QKbu7O+qx+9wZpukDXVodtrZdKe5Lig9P8+9OaugfrlER2Cs5MrhO+F5U7Ds1FV4gYZ/m
	 vYTXkd8iXtzEu570qZM394l81ZFo1teHpT7HsvOjmrBxiQiyuHdqLq+z5sgu/VLoQohal
	 Qvuo1+fekU0wi0oq+zZFoCLtPkuhMZmUBIQ9j6aWaaftrl8DTNsERw8Nupbe0vhQKlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511752;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zMOSp8FfSJOd4a7l9nYXWbSJ5qRATP+Vh4Nsk5dOT58=;
	b=p8qkjLTOL6Z1633JNcb9piwa4IB7ALTGlYoJN8sxyPx6Sv8OkHryKFSRv8DojziZz8wG
	 XThYFpjuwYoaVyQ1EK5Jgiwg/28CjD4D421M/y0rmFyAxOGnamsG31ouepkqUhz5yFLDJ
	 VblQtOiDhTYNq+sqj5bMI7xi+2C5H95pBXR/2zx7v/eB3iWrDOMoANqx4kXtU5Avi+x8Q
	 gmPwKe2+Wsxpwr+FIgzip+XjiTQqJMn5Ux2knxWXIA+4YtrEOB0uVB17rzkWa2P0VGu9r
	 a8tD6I9AN84AFRUuljseiBdOt1+vjVfzGKQ4I1pk1FaRl4IOAp3H/JyJ92T+lcAPF0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QER1AxtD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A8E5606A332
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 12:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QER1AxtD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D4561F01568;
	Thu, 17 Dec 2026 12:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511751;
	bh=zMOSp8FfSJOd4a7l9nYXWbSJ5qRATP+Vh4Nsk5dOT58=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QER1AxtD6qregQUPyy5bamVc7W7kCftRjaeAnWQrEe5ptQpq9mEScD/iUxMnq/i0v
	 IvKtk8kBSnWLuQEI7JrXRca4D9xCoCqy6Dw2cAifoowX593d54P9kU74Yqq4Hgwn1N
	 bAOtB5LCtfeCxyceTO1+Q+7pScongbcX87vDEq6GZMu3W8W+8rZOmFWzMw1r2XyBOy
	 Yj/K6/kM5vudX0K8RFdRXZ4sOkkGy5b0bcleEIWPG2DzG+KVfKVYPvpymEbSTFsdSw
	 Fti0pMQcGpwp6D4RIXgH1LPsHqkYokKwwiL1twgVdu81yzDyNj4Vg2NcfoUmhI6ZBL
	 0d6Uj1oE6jdvA==
Message-ID: <sashiko-outbox-275254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mfd: madera: Assert reset when requesting the reset
 GPIO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabricio Akio" <fabricioakio@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261217-madera-reset-request-v2-1-2b008dbf9e46@gmail.com>
References: <20261217-madera-reset-request-v2-1-2b008dbf9e46@gmail.com>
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
Date: Thu, 17 Dec 2026 12:49:11 +0000

> The reset GPIO is set by raw value, low asserting reset, and the probe
> releases it after turning on the chip's core supplies. It is requested
> as GPIOD_OUT_LOW, a logical value, though, which drives it high when the
> device tree flags it GPIO_ACTIVE_LOW, so the chip is powered up with its
> reset released.
>=20
> Request the GPIO as is, then make it an output driving the line low
> whatever its polarity.
>=20
> Fixes: 16b27467f46c ("mfd: madera: Add common support for Cirrus Logic Ma=
dera codecs")
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-madera-res=
et-request-v2-1-2b008dbf9e46@gmail.com?part=3D1
