Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743930;
	b=xnfhSeQP/tQwD6sJ52g8f+z5/dgpU68qxB3R4SX2mLAbSOZVDBzhAiIM7137odTXjLEE
	 Lh+vTf3VtXiNSyzb14Hs8bTjKyVb3IXAwgB4N/aCjmporFpr8Ck6zn990y4Z3soemq1dN
	 TFxai8nBEviUCrkJqH2q8I8ToiDXfU/8f4u38P/5ORy91WdwFxm5ecHfelvUkU3y+FK+J
	 1I53ZdQTlgXWbN1so9CdIzW1DtgmAIdOQRzni3XTJ/Om672fnclksz40svm6BiZobFd32
	 5HgWU1Iyq+dRcXaEgtJChcjD3pl4ZrqdgUv0/3KeAe/uCdr/WpgnbGHUk7bOqNLqVqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743930;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=33B78JY7IQ19crw3Xb9wOKGPS5xufEe4q9Yofx7/33U=;
	b=JLvFIzSO7kmWt/NrkxUK1bvrRGgpwXVC8P8+Y3oa172vXgCj/HlVUNplVGyhe8xVK8z4
	 2S1R0S41Aci2AW5qqlguinFkt0uuFqRNK7pNRGoJ46dwux3SALXyKDTqoAwMFTawvg0jN
	 uYeVqerzdln10Q61dd9Zz9DNE+/etPWFNJQLgK0cWQI5vhC3VrvgS78jclNpQkvg7yRZU
	 yv8JFxJr/TKzOp9IdfM4C2hAryz4p+HNNXgceB0z5Qk0wRmdjLc7Xi47Lvf2CPzqfqUuQ
	 nBSZL0qqZoXN/m0bmf/lughwAujgoew+xrz9o47oddeVOda3TRTHSGo9MbsNDtroAOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVwFpIdg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64B8606A32F;
	Tue,  8 Dec 2026 15:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVwFpIdg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B9E21F0092B;
	Tue,  8 Dec 2026 15:32:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743929;
	bh=33B78JY7IQ19crw3Xb9wOKGPS5xufEe4q9Yofx7/33U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hVwFpIdgivxrsyl+9449LxCOPLCysuQLyZ7BrPL576DqaimuwmQ9VkXH/r//+4QEy
	 +XU+RGoQiXC8qY118uZ6d/00ybf9Z0et0vf6MioRQU2SRl787NgA2Ss1Slk/IksOdo
	 pe2je4AU9b8vSW6zCpZ03/pTHFOIDuTJEMoPinUSrZVrqTVNl5HQtHSnX2bpEoAHrm
	 p7oSCNzV+W02kzXb8QEqDKQBFIV6lXWRKQ/IONIN+ivt2GmIm9QYfB0zyqlFbLU2rB
	 kzGvj1SZ9dluN3CwT/r74LsSpbwiWOnYV8xVCbZtvDiJmqCiN3hYhVC+qCKB7rbt+5
	 Mo8y7f9SLYELA==
Message-ID: <sashiko-outbox-256904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/8] power: supply: bq257xx: Add platform device ID
 table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261208150146.591931-8-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
 <20261208150146.591931-8-jerrysteve1101@gmail.com>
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
Date: Tue, 08 Dec 2026 15:32:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] power: supply: bq257xx: missing Fixes trailer for autoloading
  fix
--

commit 2004843f5b011c0835a493abade43a3323d62123
Author: Jun Yan <jerrysteve1101@gmail.com>

> power: supply: bq257xx: Add platform device ID table
>
> The bq257xx MFD core registers the charger sub-device as a platform
> device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
> modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
> the driver is auto-loaded when the parent MFD device probes.
>
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>

[Severity: Low]
This looks like a bug fix for broken module auto-loading when the charger
driver is built as a module.  Should this include:

  Fixes: 1cc017b7f9c7 ("power: supply: bq257xx: Add support for BQ257XX cha=
rger")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208150146.5919=
31-1-jerrysteve1101@gmail.com?part=3D7
