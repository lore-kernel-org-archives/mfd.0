Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231833;
	b=pFGqffSD1fdQagh62vNb/JoEpoX0KUkHL2wJ3RDHEKY9Z/u3wZgqmYXGFgWcYxckFsJx
	 v5PHmTO2et2bo03D9iP8tE1+w1htJhSg+vGBz76kHGld8XsSr+9oLjAZyqCd6ueXWZuz+
	 7XLW5QFK43ly4q0pDHsOAo3eirPyE2KiU21xrmMbLbuY0/J/6uYGstHMpca2JhDAtxx6t
	 6ElxOXTacO3pWuUAdxQIB4Qky/+B3hovq8gDwoh4RSE2QXy0bDEddcWLL93gAr5TfB9Wm
	 k4CshLFMbsfUiOFuZQavwiyOzBJaxT9CKmP7tHT9DYYDdQ7p/gtLo/DYdJU9fAxfB1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=60egfN0tk74q+wEeLO2+goqrllFxJvvTdlodHUnd2ZM=;
	b=wF4M0fVqMibmE21tDOgiF62M0DTb/e8+AfrZeMFTFGQylizJsZ1Dq+rYNNqPxw9kprcq
	 QgKWMfHVN4m/k2J9nxaK2F9aGicA54LboSPIgv4gRe78pI95o/LcKwWbfdcJjUkA5wkw3
	 PBi9jgq5CVsdczsVNq7Wnlbtt3w3rgkpIm8MniqBVpCnhN3fLue94J8gDS7Hudrshmr4X
	 lza1BOYnyrb+kBj0NbUG+UAzZWZF4QHwaDdBw1HE3Nbr4cqTwL/aiXdN7wP5g1QXGK1Z5
	 xqOIFlgpxWZzvfcm3jC5bHedq9NGAAQbAR+Z+Hhn8XCwmkiSlYECAE1auYnZuTxB51A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqs5DUFn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2608606A31A
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 17:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2608606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqs5DUFn
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38692f62b22so3412590eec.0
        for <mfd@lists.linux.dev>; Wed, 02 Dec 2026 09:17:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796231832; cv=none;
        d=google.com; s=arc-20260327;
        b=FKZz7qA85CmiV8A+ZrWytdtkrhNKby8dyT2x9Z1wZ8pfSGfThfhxHMq5RKMkA/k99Z
         WV7FIF0mrY3ZEtgGraHGqu0/HM2aS/oEeypHliXiD/CJ8cVXK4gm4v/swACieu//bQ5N
         lvNqWsXamF9Sy0V5NxraiZYGzpJv89gNWY+eFPIXTIT4ve/+ZTSL6uk8BbPNtLSs3nc7
         gwmKIFIv4efNJAqOR7w0Df2twth7Mf2WX5GsZbwjDeuAYvuBScfWFi7mMW2XmAWulEbq
         FS/o/ZvpUkG8AP6/+m2vQiZPoqi6gzRsoy/iLp7LLWL4njxdnnxol+Lt72gIWxhAxf/x
         Ammg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=60egfN0tk74q+wEeLO2+goqrllFxJvvTdlodHUnd2ZM=;
        fh=CHgCeKBdJnJ8ovwbXACmvakWM2vxMvoFEAq+qFMncXc=;
        b=Q9PCwBOeLRAaXc+7/Ygy+hncoCV5m/+3CrlES86gWPuntcBz1spBDLo/bdc+h3LOtg
         ojwpV4Y5DYezaagc+W5VH8h7Qg50051WUPiUlrB9yKzEP+PAnD8GJdaAHOY16/K3VrKQ
         dAZBRTCdp9KAr4Q0kAiP1IEOrAoJgGsbEPqlNyzwmtL0qe1i+GV5Jv/eRRiQ/qiDKL6Z
         3UW7TZOtsRcdzvIBU6/mzDjdDLIMGx7awtmdrhOSo69YSSQhenCdOM2nhA+YbJIKSZ1t
         IBX9dV6VUzxaKJP5r2vQ4Uq/BieDfIp6BCzqU7lonFE5T1RaqmGsYZkbrq6jIFh2DQXx
         w1DA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796231832; x=1796836632; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=60egfN0tk74q+wEeLO2+goqrllFxJvvTdlodHUnd2ZM=;
        b=aqs5DUFnhSVrS+cyuKHsVnw9hTUR5K1HV5E/+S4AJGpwqksQmuLRurzPBt8v3kE+jA
         5lOYvfeXQ3o6jRlfrn1cUbK/TdF1nfgpSwaBA27T0eRCAogOSCP2PirDzCfhyGfdcM9D
         xmrfMbG4VD9BV4dWNCc4shWDGEfGQvyjpvd18afiuZyh13yQ5G14STX894n0q4zETc1c
         0k/imGO/LUE3MfIxkYcMRLuAf0lbnHwDLi4rkoDo0/Fe7uCh3ubx1XAw049qPrVSylXg
         23NBKa1i+IG61VXqQ+FkSXeXouWyBnTIr936nF0PI2nGNFiU7VA19CbG73w84ufbcG5C
         tGRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231832; x=1796836632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=60egfN0tk74q+wEeLO2+goqrllFxJvvTdlodHUnd2ZM=;
        b=TwKsdxfNxajgD3QteNdu7khyELZ19HrqoFESDEiC9SdIOKtvUqqL8mj5QM6qdNRgDr
         TrucCS9dJSwaUESFKPq/Qc7qeWvq6RVUEGOGuZrMwTx6t9+Z6a86Ox0CdEgYjJF2Pxsg
         +hOi8jxCkWUjY9LX9to4ytLw+ZyKW/LTvDgIsiXcoW1QVtrHjsR1XVxHzS2GF2H5bWa4
         xhFLNeFqFvO2GUmb3Clt9c1fSEsnLlyrwE+Ro6QaVKzeQXrSn7Win4tf6/NqdX3aXofh
         /+y1NVd+Ft7Kxnf51U9ubO/l+GiGWOpNDLLISSbfBSVJPcTasJY+lhKO2WUFTUt2jxCZ
         QaSA==
X-Forwarded-Encrypted: i=1; AL+hErGWfQfe3GbWFct3deqROaKfSs3LLcgS+H0Ia7bW2o26owwblM7V50vlw9wEv75FiGvfLcI=@lists.linux.dev
X-Gm-Message-State: APuU4Z+bD++tmIH1D2+iOf4PYDE5uwhmBXbqpL0O9hSH7h7UpPimEL15
	zQZWx0BfxsEsT2+lH0KtspY72S4FiTqHdOlRgTx6SteeHeTTy+Om0lv5XNeGbjFz9j2FgLA8xA7
	VOMtiB1a7ku2UdAi4XzqqcNv3tJ/wFYo=
X-Gm-Gg: AZFdTZd7D3O075xPU9t9zM3Y+On5n8JtDu+65MKBFp8amN7ZfFk1Bc1IzDiVKznSjgx
	rnm4RSJGigoObi5ky3xBTqFhjF0PEcozJYG2jb3KE2y9ZY4MfkJaiujfklOfF95DHW6MnYbecXk
	SVK4PNXTvOXzjUWrAZUYKnvtWyUgCjLEj3+YiGs28lST7uJmqETgvcNR5Iqmz7Xr1Yy8RQ6HqGN
	xgeCOC/xiZyoKYG71T7awb+Cj3umazwUbnpUcweymmw6wgaAFea0+clHE71QpAehfDFLM+hFYJo
	xikrzpvUmgn/2WEBRzusGqAkY+v5RXHDCB3jiBzgPriPlqfEM8h7JopjvUYkvB7TULyTHDphgjd
	eOHG1JFZy1frTWsAVcCMwKvoulo0KoJQzBtGpEAllVZzXGlCJA91/kzblexDXs8qY+d7QsMaDAx
	EmqkeVcVioMT7g0GjBMdbhPxFdnsq6A9oFhRl02S+xflZVVjCAe/g=
X-Received: by 2002:a05:693c:8819:10b0:387:30df:333 with SMTP id
 5a478bee46e88-38730df035fmr3362401eec.11.1796231831557; Wed, 02 Dec 2026
 09:17:11 -0800 (PST)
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
 <179568533810.32537.9645200165381940400@kernel.org> <CAPVz0n1yq=vfEj2g0D3bMR1Y8viubphnEABJUiDD=xKMxjz0xA@mail.gmail.com>
In-Reply-To: <CAPVz0n1yq=vfEj2g0D3bMR1Y8viubphnEABJUiDD=xKMxjz0xA@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 19:16:59 +0200
X-Gm-Features: Aa3M54piT_ahdwyhc7cFKhCG01skzpel4yy2CMkGrM_qpupUQ0ReBBlGdq3b7Sw
Message-ID: <CAPVz0n2yqS-UEzuMHDvxGeW+GBXhsHy603yaBEmQM0NkSZuTLg@mail.gmail.com>
Subject: Re: [PATCH v6 2/5] mfd: max8907: Remove platform_data based probing
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:48=
 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> =D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:=
44 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > On Mon, 23 Nov 2026, Svyatoslav Ryhel wrote:
> > > There are no in-tree users of this driver, but it supports devicetree
> > > based probing, which means external dtb files may exist that work wit=
h
> > > this.
> > >
> > > Remove the unused legacy code and make this a DT-only driver.
> > >
> > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > ---
> > >  drivers/mfd/max8907.c                 | 8 +-------
> > >  drivers/regulator/max8907-regulator.c | 8 +++-----
> > >  include/linux/mfd/max8907.h           | 5 -----
> > >  3 files changed, 4 insertions(+), 17 deletions(-)
> > >
> > > diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
> > > index 2f91791410538..a0e0c480ff43e 100644
> > > --- a/drivers/mfd/max8907.c
> > > +++ b/drivers/mfd/max8907.c
> > > @@ -188,13 +188,7 @@ static int max8907_i2c_probe(struct i2c_client *=
i2c)
> > >  {
> > >       struct max8907 *max8907;
> > >       int ret;
> > > -     struct max8907_platform_data *pdata =3D dev_get_platdata(&i2c->=
dev);
> > > -     bool pm_off =3D false;
> > > -
> > > -     if (pdata)
> > > -             pm_off =3D pdata->pm_off;
> > > -     else if (i2c->dev.of_node)
> > > -             pm_off =3D of_property_read_bool(i2c->dev.of_node,
> > > +     bool pm_off =3D of_property_read_bool(i2c->dev.of_node,
> > >                                       "maxim,system-power-controller"=
);
> > >
> > >       max8907 =3D devm_kzalloc_obj(&i2c->dev, struct max8907);
> > > diff --git a/drivers/regulator/max8907-regulator.c b/drivers/regulato=
r/max8907-regulator.c
> > > index fd227fd136121..84de0c443c945 100644
> > > --- a/drivers/regulator/max8907-regulator.c
> > > +++ b/drivers/regulator/max8907-regulator.c
> > > @@ -274,7 +274,6 @@ static inline struct device_node *match_of_node(i=
nt index)
> > >  static int max8907_regulator_probe(struct platform_device *pdev)
> > >  {
> > >       struct max8907 *max8907 =3D dev_get_drvdata(pdev->dev.parent);
> > > -     struct max8907_platform_data *pdata =3D dev_get_platdata(max890=
7->dev);
> > >       int ret;
> > >       struct max8907_regulator *pmic;
> > >       unsigned int val;
> > > @@ -312,10 +311,9 @@ static int max8907_regulator_probe(struct platfo=
rm_device *pdev)
> > >               struct regulator_dev *rdev;
> > >
> > >               config.dev =3D pdev->dev.parent;
> > > -             if (pdata)
> > > -                     idata =3D pdata->init_data[i];
> > > -             else
> > > -                     idata =3D match_init_data(i);
> > > +
> > > +             idata =3D match_init_data(i);
> >
> > In v3's changelog you noted:
> >
> > "added idata check in max8907_regulator_probe() for BBAT/SDBY/VRTC"
> >
> > ... but that NULL guard around 'idata->supply_regulator' seems to have
> > been dropped here?  When a DT omits the 'bbat', 'sdby', or 'vrtc' child
> > node, match_init_data() returns NULL and it will dereference a NULL
> > pointer, no?
> >
>
> It was accidentally removed between v5 and v6.
>

LOOL, it was fixed BY YOU!

https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/=
drivers/regulator/max8907-regulator.c?id=3D8c7542439d56f734fb6598b141c14e69=
b705e2fc

> > >               config.init_data =3D idata;
> > >               config.driver_data =3D pmic;
> > >               config.regmap =3D max8907->regmap_gen;
> > > diff --git a/include/linux/mfd/max8907.h b/include/linux/mfd/max8907.=
h
> > > index 4be3c2370e2a4..e222250f0cc1e 100644
> > > --- a/include/linux/mfd/max8907.h
> > > +++ b/include/linux/mfd/max8907.h
> > > @@ -227,11 +227,6 @@ enum {
> > >       MAX8907_IRQ_RTC_ALARM0,
> > >  };
> > >
> > > -struct max8907_platform_data {
> > > -     struct regulator_init_data *init_data[MAX8907_NUM_REGULATORS];
> > > -     bool pm_off;
> > > -};
> > > -
> > >  struct regmap_irq_chips_data;
> > >
> > >  struct max8907 {
> > > --
> > > 2.53.0
> > >
> >
> > --
> > Lee Jones
