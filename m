Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997015;
	b=zZLD3/XPpNuzySs/8m7jazB1ujXXMO1Zm5NNFY6wDhORtr2WtnWB94icDVly12RsDRCK
	 9CWX5WI79mMFuEI0sJhS4W2ZxL86d9YYDqpjhf6c/WJKr0oT4TYzPe1kxljKkvzuCc9zS
	 /dbZOgXtzenQe8QUkAejH6hsx4NI19k4PeH0AZwZs66RmCNiOY8fDUCfBLElmfSsJQ8xP
	 BU2Hag/FFZag7AtW5lf15/dnm9f8apOZH6Df1Es2W9CDcNgRJIbOiuyoEe+erttYbAfKp
	 3EPyY1LLJ5GIgTEwnu7m8zeMg4w8/Mn9y9qAdKM5UQdD533HXhi/Ffp/SeRc03oSPKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997015;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pgF4laATuqHJZLjbtadcRag744sc2stDvnpTL8UmgcU=;
	b=brT1AHxROV/JL3BgxptRDu89KD2zvSTo4+X9bqYIeR/65iR02TB6JgqUlmvYQsubDYGF
	 hKB3Tgrm9aj7YHK9FMNYI+rWitnL/ELeaqH0OtjpL0IFdusFhesofnalxjaHq343rw83D
	 5hVTJCAbQMSPbRWsHpHdMiKE4f7ONI4VdoACpBi0QbNr9i/oWL2+pldcCJrFy+SIZE7kF
	 7sxr7GI2SyQHF8dKJsKCi4+ROXQbBayYaRj70J4Rr2Dqc+VuI8H682vRvLaK+FW43s/Er
	 Qq9k0wk0l5vsFyl81obEQSbLS42n4tGUDEjdu3wFzqROF3QmOMMaFSRHRk/ceXjY78A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYJ1uXAt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D22B5606A336
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 13:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYJ1uXAt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9240C1F00A10;
	Fri, 11 Dec 2026 13:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997015;
	bh=pgF4laATuqHJZLjbtadcRag744sc2stDvnpTL8UmgcU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FYJ1uXAtmYnvPML8tNX8169srK64Su6DXgo4B/zARc+T3XyhgGwsL7jvUUAhxHPwJ
	 3jLpg2Kol6xuaqS+b7QX9CG6Js23U975zQIAvK/tGRvmHCr7APUQkbubig1ZolB3V3
	 RWZHuCXZXXLqeCcB1t7V+OzDt5IsdGmtMf4oh1kW3ArmMDeYVlF/aUtq7tiGV2+m1W
	 ovnnPdMje5hERWLrtVSlLMmaUZTk2r7EPlKjR+UJ1xn0bgAuEWBBMvZct1rKMgVmBW
	 b+3MOgYp56R2Ew5lOXCZ+Lz8Kt9hPUxWolymoCbXSxTpmkjgZEx+/gZ02+0BPKdWpO
	 /SXvU1DSAgtsw==
Message-ID: <sashiko-outbox-263559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: tps6586x: Dispose of nested interrupts on driver
 teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261211133822.20305-1-liguangshuo@mail.sdu.edu.cn>
References: <20261211133822.20305-1-liguangshuo@mail.sdu.edu.cn>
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
Date: Fri, 11 Dec 2026 13:50:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mfd: tps6586x: missing dev_is_platform() check in
  __remove_subdev()
--

commit cff1336291dd11a4953b53d859814363f1790300
Author: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

mfd: tps6586x: Dispose of nested interrupts on driver teardown

This commit registers a devm action to dispose of nested IRQ mappings and
remove the IRQ domain on teardown, switches to devm_request_threaded_irq(),
and changes subdevice removal to skip MFD cells in reverse child order.

> diff --git a/drivers/mfd/tps6586x.c b/drivers/mfd/tps6586x.c
> index f524bbdc8f3b7..be0c075173b67 100644
> --- a/drivers/mfd/tps6586x.c
> +++ b/drivers/mfd/tps6586x.c
> @@ -218,13 +218,16 @@ EXPORT_SYMBOL_GPL(tps6586x_get_version);
> =20
>  static int __remove_subdev(struct device *dev, void *unused)
>  {
> -	platform_device_unregister(to_platform_device(dev));
> +	struct platform_device *pdev =3D to_platform_device(dev);
> +
> +	if (!mfd_get_cell(pdev))
> +		platform_device_unregister(pdev);
>  	return 0;
>  }
> =20
>  static int tps6586x_remove_subdevs(struct tps6586x *tps6586x)
>  {
> -	return device_for_each_child(tps6586x->dev, NULL, __remove_subdev);
> +	return device_for_each_child_reverse(tps6586x->dev, NULL, __remove_subd=
ev);
>  }

[Severity: High]
Can __remove_subdev() cast non-platform child devices of tps6586x->dev to
struct platform_device?

tps6586x_regulator_probe() attaches each regulator's rdev->dev directly
under tps6586x->dev while tying devm_regulator_register() cleanup to the
tps6586x-regulator MFD child.  Iterating children in reverse and skipping
MFD cells now visits rdev->dev before mfd_remove_devices() unbinds it.

Treating rdev->dev as a platform_device frees rdev prematurely, causing a
use-after-free when mfd_remove_devices() later runs regulator_unregister().
The wakeup child from device_init_wakeup() is also a bare struct device, so
mfd_get_cell() performs an out-of-bounds slab read on it.

Checking dev_is_platform(dev) at the start of __remove_subdev() would avoid
touching non-platform children.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211133822.2030=
5-1-liguangshuo@mail.sdu.edu.cn?part=3D1
