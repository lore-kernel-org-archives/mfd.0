Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033466;
	b=Qk798o5ScCwY+4sy2zz41inBmEDitszjGwvexuSm08k8O/b+OOXU8pHYB4Q/Ip1vtUB/
	 gFDuMOfI/P2fBGXPtHIvxP+OaYZAj7W7PdyVUpP8zMb/QCXzkC1UDCnX0LQILgXoYz/5X
	 rIIyTd94iaxMdrX81umWHHzvlo77ezHy09t4gwAchXyu9LF+MSrag4QH+EaPoCdaLmM/i
	 Y5r5BSOc4chxXrb7CRgFS2oQq2lix8sEY54OUf5lecCqdS9GoyFP8P6bI5uao62ccVqJy
	 jL+L8/JgaVLNicL8U03srnmGLtq0QfErRcY6pCMIzyDRPqYvJO/J0XidkrRwTuvJE1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033466;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=vpmeluHdaPw3AQLzQ64wgrYDMPNMHGq8uEzpuwbY7iI=;
	b=V3wBJboYcu1aNlZxEr416p7Rwk3yz0cI0D3yooXjWHZ6V0MKFruV8k1doo8paY9HmFRi
	 wtjIDRN1x/dHx6SHGi7FXj9QbQdotKAVVSLCd3khXP5cOmMp4AqwUPWdIFmY3XgkC5y5j
	 Tx4bl556bKasLoTDSO1Y4mrYp9YKUL3M4YRArpUB/+rYSJl7vRjXvBtzRGR2luh5ZiJTI
	 OtpuQn0iv1ebT9Jr2bTdLSfnW67F3TInpJPLi4XdMvikLWSaIbgyVdWiZ6Slcn+KfZ+Xr
	 cX0Q0slkwWZvj7m/0LkbGy6k4s1F1simm6zCbeyFe3kaLDUi+xDS4X3IwIsHY1drJIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W4OEI/kW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F63B606A320
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 10:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4OEI/kW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 616151F00897;
	Mon, 30 Nov 2026 10:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796033465;
	bh=vpmeluHdaPw3AQLzQ64wgrYDMPNMHGq8uEzpuwbY7iI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W4OEI/kWoVacdd4Kr/d6rFG2Q9I2hEAS424ZHuXRA4igUdoL2O+z5KafxRHlD1S1B
	 4R7TC0p/oaUOeDHewQUua4r9YoXrF0J36ApOiqE5O0yfWYakSWfg2NJ3uo2SKJ3FVJ
	 94YCKhiUlxVvfS0KSwW9BTcu8jSHEmnMkxPU0gxLxncbseXlwlA4HlekIia8yhBekt
	 ddx5ii1Y7a0+E0mLONRxIscD2aeZDL00C19KhwIHwI0CYQNVw/sqyShqhH0rmEPhyC
	 CtphByaiBtLuPq++rjcCI1MQpQLrKNqcqGmB3L6RGE+yZxa+axqE9dnvWB2ovH1Q2l
	 VP8Msg/if/GRw==
Message-ID: <sashiko-outbox-240831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: stpmic1: Do not ignore main IRQ mapping failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Romain Gantois" <romain.gantois@bootlin.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261130-stpmic1-main-irq-v1-1-a3b05b289abc@bootlin.com>
References: <20261130-stpmic1-main-irq-v1-1-a3b05b289abc@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 10:11:04 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

> The PMIC's main IRQ is found and mapped with of_irq_get(). The driver only
> errors out if this function returns a negative error code. However, a
> return code of 0 indicates an IRQ mapping failure, as indicated by this
> function's documentation.
>=20
> Treat a return value of 0 as an error case, when calling of_irq_get().
>=20
> Fixes: 51908d2e9b7c7 ("mfd: stpmic1: Add STPMIC1 driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Romain Gantois <romain.gantois@bootlin.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-stpmic1-ma=
in-irq-v1-1-a3b05b289abc@bootlin.com?part=3D1
