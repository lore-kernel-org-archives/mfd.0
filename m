Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230119;
	b=frUYoeTB7kScmPx9lcWCINFhVRIal79bNwp31wUZQf0vXx/na/MT1b+ivBWZbn8em6Pw
	 KPjy7exnf7M3T3sfRx/kb+bMptIk7cVKM7FgIjbetdDal+gQshzrU3+xH3ktS4B7nkyRK
	 W66ecbdpLbH9pm8Kt8xdL69IhrZmOBG8+DIQPvunhnhYRSiy2uAz68SFbaEhcMres1+qL
	 D+0cRKewJxA1uhwPL+ryTWCdgE4SigG+8U9nKz4/HMAt2T+QubqwleU/RLPEfIQu63XBI
	 L1RihJUCRHBvu9hAxLJW6tvSWp2okfwyc70r3xxW/Vm+2QZWSBOzLGcXx3GCcJityVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O0rBOAJCWWi/rr1ihKVoXUks2/IVTehSD/2UWF5rv6w=;
	b=kWYQKuo0sdGEqVN780ztmhgi357iFtkM3RlcY3f6nHDVfxPTjagMZYU2uQBdq2Cd3nvz
	 lA0ZaZvOHCLVyfprE8aSZwEwtVSSDRQgKNMoybMn98s/RVvsmg+MgRAE0r2LQh8H7+DX3
	 8GCAI4YnJxQbsZT7Q5K4GfHFEA1OJVRUAI48nApbXEaHbmIP3emHo6MKoRYOXY780UuB2
	 /NXyTM3kpyMGH4Rt3CWYBdV5hmpP/zffPYl8R5ImSMbsV6ew49EoCPc4tZ3jYhmrK1kTx
	 Z/63+9JaEmE6vLW5CZ3HCzQCaif2IWf8jU7pkjfquMTbIPLJzK/4jlgPmA8IPtvIPFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZTWRISNX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C49606A322
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 16:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7C49606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZTWRISNX
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38692f62b22so3334857eec.0
        for <mfd@lists.linux.dev>; Wed, 02 Dec 2026 08:48:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230118; cv=none;
        d=google.com; s=arc-20260327;
        b=jR0rva6fuqE6RUYvjos3715YBF0inBd1rZ+Im3z9FvUlMSg+KJrLSRUckBHmvIJKpe
         esIZMOsCTrD6dVpebfOQWrvJqe7qQi+QI6BgJ/h8H/JNchhU0vyCFRx+26BKz8Z1ZQkU
         g/7Ljg6l0DRhWSZBqOzkvkyXV/+Ilt5XYrKIBtyIG5AlBaiKUioqRq7s9frnUgZ8eM0Z
         hVQRY3LXLeo+/3s8m94wpdinJVi3OhQErd+LALx4FPKSR3CWm1yk4W8f6OPwTfllhtgJ
         7Grri+plHy6Rrsfcs2aw2ujOu39vYoWGM074sPNdCOOvkqvqXSn/yN9GZPE6GS5UthXH
         ReVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O0rBOAJCWWi/rr1ihKVoXUks2/IVTehSD/2UWF5rv6w=;
        fh=LG2gQPWPZ/O1m93u+Bfl5UsxFAZwISv9H/imGz7kMJ4=;
        b=JPD+vU09pTaXuEoMc411h88PEynejV9BKS4kHYNmE89lMfPlWf6I7N4wn0NNJOdIGF
         XeQJYgdLpfwww+T0Ods0lxRvotF+WTydnTiJS3cEs0orOIkMMY2/FXZsKLVLD67jpjx3
         vwMnVPaimp2sjDzILqLFpibXNW6jTTu09ZPCy3UWLnlxsgZkpE1JLJ0KM3RwNVm3Ykum
         TRTGCI48HzDjDJDjMHbkG/ObwxjiVAKEhae+Va4Nt3yzevKiMgOMBswAo7g/pKXNBfi/
         s8/eM61jRwW/d2aju2YwfrwiLrOqaqq3JQgozXKEWbp1FsvdQDZlVSGMyHokO0pzjKDG
         NehQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796230118; x=1796834918; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O0rBOAJCWWi/rr1ihKVoXUks2/IVTehSD/2UWF5rv6w=;
        b=ZTWRISNXoIMTmkjQjeAk/k2SJ9haLtsrzHaj8UTNOCddlF4uZSNFVyfI79QrDx4ckZ
         /WEvlZ4p3uH41DRcewXF/TImRoF1Bz/QBIXPAxa38nHfcLAKsM+SGu2phFEwzziF0/rY
         O7TpwznrvrInJzwtUZ3Vcm4b8C66XwxnKCZai4DIspGh/UQrkTyutW+DlNf0WSEb13uc
         ha4jBu/v+d7AWC7hF5Y8bMO56KP1abADqqqggGDpeNaczv9RjZjrKTALpp17xDEJwk2j
         ymWzM2reJfgKOTcU4lD4pTt//8t9m+IVtIrr5xV/Ja4dkTqSWH7esW3gFHZri+RLScZH
         rfhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230118; x=1796834918;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O0rBOAJCWWi/rr1ihKVoXUks2/IVTehSD/2UWF5rv6w=;
        b=2vK0aifF/2XPZ+6yot6/HsArp1RqFvZFLRZPZI27I2LzSbjMVio/l8oFQEdVk71V7G
         YHUOBCvFhDDYDJG8kdzU1bisi6knuwmnWFvMrym8KShXWYXu9HhkIXDpx8IfBhz2UPoC
         dvPcRqkB0YvojnPwHpR9Ubpb+dNBeD3Qo2/uuziOxp2PkYBK0ZPXLUWsmZEoKJRVOF3W
         B1H0u0NHTWh/aaGFpF6NBjE0wQMmdx0xJl/3hGPGLxYayC3BvvkPkuWiXDmxES1ZKRg9
         DkPLTYgJHZicIoCkSiXTEs4AeI5sPiqnF0RMnfHSWgdk54mv58VfSjPu4GTPrLvRoSwA
         pU9Q==
X-Forwarded-Encrypted: i=1; AL+hErHFbCQqCO8hxbEKFL6g4gIslE5L3Wgw0Dx4R745CWGs5iM/Qn/0rz9Frhxnszx6oKDBn9w=@lists.linux.dev
X-Gm-Message-State: APuU4Z++NLEOKL6j2uyXXormEI/b+zDjctVnyCJ6Ca/tZrs0SU//6MLa
	AH8L+9v7NxyHXKoDAySaqk5jLc7HmvMhepHxQ8Hgj6zyKc1u+1JaJ2j3ktL/tRmZDg2vfBQQ3hp
	4EYT/us+NLhzoflAjoWlBVmdmy6LferE=
X-Gm-Gg: AZFdTZc+Ax6QEjTcTbXECz2laV/z7TbSapgBBbuySfb4GHMVqdblMZZE6ZrHdrGbXg+
	+uMRQc9rRCZTQhyw92kxy7Q+FWSEXav0FsHfeLwXQMLNVeyqrQBY4NOuGsMvzOIxI4vPemGv5ra
	rWcTaNnPmrD5y6D1exlvwtB54Ih+4IaFMMBFWPnmzwT7qpyJGkPNww9J+lgRMP5/Un7wXpXLskH
	gMWZr0rR6gzoQB0IHIN8nY06ndCLAYHuZNnW3JzCRKJ9DaKO9cgjWIRMm0AWnv9I9kE8faBhhlE
	w+9k2cGhka43GmKQp/H49GuJs4ifbhm+d3IkxaUZt06yXmvEEtaszlWLohjAvVyNYveZynvnIEn
	qfl9UQTLdQhfqkBDyuIejS94QJ7Pb7e0bK8I8taDGUIA+T4Y8VNM9uDc4b7rIhnHG9nKMC5tPWm
	s2bEfpYRQAbgC7rrKNnlhtXoxOmG02LQ==
X-Received: by 2002:a05:693c:414e:10b0:386:a1ae:6762 with SMTP id
 5a478bee46e88-386a1ae6d5fmr38408098eec.36.1796230117856; Wed, 02 Dec 2026
 08:48:37 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123150224.199601-1-clamor95@gmail.com> <20261123150224.199601-3-clamor95@gmail.com>
 <179568533810.32537.9645200165381940400@kernel.org>
In-Reply-To: <179568533810.32537.9645200165381940400@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 18:48:25 +0200
X-Gm-Features: Aa3M54pSXbcTIByy7HVwBdSZdzM5M-4h_nIemExKOggS299q65a0fuS_XJnFwzY
Message-ID: <CAPVz0n1yq=vfEj2g0D3bMR1Y8viubphnEABJUiDD=xKMxjz0xA@mail.gmail.com>
Subject: Re: [PATCH v6 2/5] mfd: max8907: Remove platform_data based probing
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:44=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Mon, 23 Nov 2026, Svyatoslav Ryhel wrote:
> > There are no in-tree users of this driver, but it supports devicetree
> > based probing, which means external dtb files may exist that work with
> > this.
> >
> > Remove the unused legacy code and make this a DT-only driver.
> >
> > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > ---
> >  drivers/mfd/max8907.c                 | 8 +-------
> >  drivers/regulator/max8907-regulator.c | 8 +++-----
> >  include/linux/mfd/max8907.h           | 5 -----
> >  3 files changed, 4 insertions(+), 17 deletions(-)
> >
> > diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
> > index 2f91791410538..a0e0c480ff43e 100644
> > --- a/drivers/mfd/max8907.c
> > +++ b/drivers/mfd/max8907.c
> > @@ -188,13 +188,7 @@ static int max8907_i2c_probe(struct i2c_client *i2=
c)
> >  {
> >       struct max8907 *max8907;
> >       int ret;
> > -     struct max8907_platform_data *pdata =3D dev_get_platdata(&i2c->de=
v);
> > -     bool pm_off =3D false;
> > -
> > -     if (pdata)
> > -             pm_off =3D pdata->pm_off;
> > -     else if (i2c->dev.of_node)
> > -             pm_off =3D of_property_read_bool(i2c->dev.of_node,
> > +     bool pm_off =3D of_property_read_bool(i2c->dev.of_node,
> >                                       "maxim,system-power-controller");
> >
> >       max8907 =3D devm_kzalloc_obj(&i2c->dev, struct max8907);
> > diff --git a/drivers/regulator/max8907-regulator.c b/drivers/regulator/=
max8907-regulator.c
> > index fd227fd136121..84de0c443c945 100644
> > --- a/drivers/regulator/max8907-regulator.c
> > +++ b/drivers/regulator/max8907-regulator.c
> > @@ -274,7 +274,6 @@ static inline struct device_node *match_of_node(int=
 index)
> >  static int max8907_regulator_probe(struct platform_device *pdev)
> >  {
> >       struct max8907 *max8907 =3D dev_get_drvdata(pdev->dev.parent);
> > -     struct max8907_platform_data *pdata =3D dev_get_platdata(max8907-=
>dev);
> >       int ret;
> >       struct max8907_regulator *pmic;
> >       unsigned int val;
> > @@ -312,10 +311,9 @@ static int max8907_regulator_probe(struct platform=
_device *pdev)
> >               struct regulator_dev *rdev;
> >
> >               config.dev =3D pdev->dev.parent;
> > -             if (pdata)
> > -                     idata =3D pdata->init_data[i];
> > -             else
> > -                     idata =3D match_init_data(i);
> > +
> > +             idata =3D match_init_data(i);
>
> In v3's changelog you noted:
>
> "added idata check in max8907_regulator_probe() for BBAT/SDBY/VRTC"
>
> ... but that NULL guard around 'idata->supply_regulator' seems to have
> been dropped here?  When a DT omits the 'bbat', 'sdby', or 'vrtc' child
> node, match_init_data() returns NULL and it will dereference a NULL
> pointer, no?
>

It was accidentally removed between v5 and v6.

> >               config.init_data =3D idata;
> >               config.driver_data =3D pmic;
> >               config.regmap =3D max8907->regmap_gen;
> > diff --git a/include/linux/mfd/max8907.h b/include/linux/mfd/max8907.h
> > index 4be3c2370e2a4..e222250f0cc1e 100644
> > --- a/include/linux/mfd/max8907.h
> > +++ b/include/linux/mfd/max8907.h
> > @@ -227,11 +227,6 @@ enum {
> >       MAX8907_IRQ_RTC_ALARM0,
> >  };
> >
> > -struct max8907_platform_data {
> > -     struct regulator_init_data *init_data[MAX8907_NUM_REGULATORS];
> > -     bool pm_off;
> > -};
> > -
> >  struct regmap_irq_chips_data;
> >
> >  struct max8907 {
> > --
> > 2.53.0
> >
>
> --
> Lee Jones
