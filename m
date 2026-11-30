Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025960;
	b=m4hMuMSZtVhqHUbNd8gvIwc4bYTJbbLN5EEBY+F2bibjghLEbw+UJe7/xJbqn/OBX2iU
	 bFBRfVAxXzk8Wl4FmPDatdmHN3zVolCyMOV6iKDrC+bq6xQbfnKSdfcOlvegZ8t7bEpap
	 WcxAKV82fyym/5T0ZfyvnikD3mHrtx1gUvq6l5CE4qbOCyIeedGwCT2AxNpYroeB55Q7F
	 NwlQqJ4oy3fK+AGjmvtrgX6ZEsnLz/3WedVFbAiL58KyCKocXQfcqQH2b3HQr8IMOgs+G
	 HmFtzc5BtYiTMBy1aiXNbAZTQDiq8wr/ogykf6ZHtfKquXOnGDgkDUjnSDHUimu584g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025960;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SkniMubyKaHEVqOZ7xgIKal1/TXfznjCF/DALD3z/IE=;
	b=CyHV7u9JnmpRQTquHM2Kc9O8BLU9f3JPHqkn1Tp4/RlFGHsBmhsBJXmG/UGrgxz1s41S
	 QvXXQu0aQHizv1TFg9vIU5IyFw8Nm8dQ+ElVjgTpfbU6IEvbTdy8NAr1zsu5XB7KrdTYt
	 VPKytHTe/YDWy0pVv2f0UBgf+Bkp2XMMc+NIpyObQtH1slJtq081KANr3fHI90HmzGBzY
	 eTRug0PGrmrH2M5g1tdeIvUnN+pSPNLUqg1yyawXEgyqdYAx1+yQ1sKQ2UPTfXE4RHdAP
	 kV0bbsC0+UL2SuNjtcOU1O+xyzErHQbLBF/spwKTEue717EzOzASP2i+brabmpjF8Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkeCP3VG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87B7606A31C
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 08:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkeCP3VG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0856B1F000C1;
	Mon, 30 Nov 2026 08:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796025960;
	bh=SkniMubyKaHEVqOZ7xgIKal1/TXfznjCF/DALD3z/IE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WkeCP3VGGC8DAvCvM07ogHP7eoIHyA1uDpC1G/TP2rQIeF9mTi0px0pEyRt90agLH
	 LG5hAfhDjRsaFQVHD5kNQzqwXJeVfLJE8DfBRhii4WcV5LjTrHy6KM+CUT8H+JmLL8
	 FTThAS6KNEIc75JMhZbBiT5MxGvKKsaRtYjiTxmv61L7E9YBDmTWX8IECInyiiny/s
	 WW3/ohEDdkLeIk7IsCOsec16+nCuNSdED0FU997BAC/xRIM0YER02l5fpU0vvGlj7F
	 AMhyc5O643U7ZPYlGwHfnalpSnQb93dfRTkcwIcb1KJg4klogy1YNgwSxky9vCU+0l
	 e9hb0eC42BaLw==
Message-ID: <sashiko-outbox-240661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: tc3589x: Fix IRQ resource leaks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wanhui Fu" <fuwh1120@163.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261130080146.2338022-1-fuwh1120@163.com>
References: <20261130080146.2338022-1-fuwh1120@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 08:05:59 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

> tc3589x_irq_init() creates an IRQ domain that is never removed on
> subsequent probe failures or removal. The parent IRQ requested by
> request_threaded_irq() is also not released.
>=20
> Additionally, mfd_add_devices() creates IRQ mappings that must be
> disposed of before removing the IRQ domain.
>=20
> Fix these issues by removing any registered child devices, freeing
> the parent IRQ, disposing of the IRQ mappings, and removing the
> IRQ domain in the appropriate cleanup paths.
>=20
> Fixes: 15e27b108824 ("mfd: Provide the tc3589x with its own IRQ domain")
> Link: https://lore.kernel.org/all/tencent_B020C4282210FCEB4C140D22B8A5E7C=
4C307@qq.com/
> Link: https://lore.kernel.org/all/20260921104730.354304-1-lgs201920130244=
@gmail.com/
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130080146.2338=
022-1-fuwh1120@163.com?part=3D1
