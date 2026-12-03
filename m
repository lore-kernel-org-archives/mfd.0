Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286690;
	b=AIpXbrTmNor+YeARSnY2g1bTpmW33hpj2+9ZcuaEAxeWQ7D+Z91YYAzeseZZaS1J+aTX
	 vIVitP74dwcLkcUSWF10pg8k4SkNLiOtSTgbnGZh0k5MhhxbudAzJYgBpE66E0r28arHB
	 hzbn7PIROnFXmUbHZo/L5HCAiNREpLRKXG8A3FtZShZR3rwu7dqfygsV0lOkJ756nq2g1
	 12rJoJ791LvMPuM0wAMjXiDIX+R24x8vdyauDHNmNckkpXUxf/i5eCz5QS63vN1DLEUNb
	 UBA1vMFUtV1o8tUsUZtjeGPdb2IKWvenggnOXSA4MEbulzH/5kWhLE0D6zkbxDfu7CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E18YeH9j5pYDm0S+51zixdSnTUuNjQAEkE/DfSY2CHs=;
	b=zCN9mhYaXlyjPjc4Ps8LgnQJ98Vg80bQT+bNAFPPgYx08lntVdYUNYvc6sVtyxRpux6q
	 wkRUD+9mUx/KdEZOxTtztoYVnxR1gNGRt8bw3FrMAgjmUs7SYi/VmZzY/rsV/BEpeKtV1
	 RYqkf7GTYa+MJQNt8drYJf993y4TcHynVZGkL+erq6By/P5aGlGhEQgWEG7JJLhf4ouMi
	 Jxj/TXapo7eTC8oqxtJjQNJRE2OhYA9WtbwMXLldzjQgtA0pQ1d0ato/Bf25GjWzRoXwx
	 ec7/E73JjCzyrEzaY9YRUmdyUV3LNkcwrytdo+VEFdxle3+VvjNMR1KQhOOMYJzrn3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lVxbCb/0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954D1606A32D
	for <mfd@lists.linux.dev>; Thu,  3 Dec 2026 08:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 954D1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lVxbCb/0
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so2327558eec.0
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 00:31:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796286689; cv=none;
        d=google.com; s=arc-20260327;
        b=Xywhv23893E4l0wKHVQw6koAiZsKUov2ZGVxH9Rp7ROWj3kBSU74QrihpE4zPIi9DA
         sMArJjSyF/SgrikcFmjTQQzoWVy4lRZ1j9u++wDILpzz9ROqJdBqFwNqV2oBV4UyUoHZ
         lQvooqF0EqybIBJebF5Vx2jsO65VCDZiYsTDrZgARv7PoM8NkCAMHksPvbbxGM/KLq3H
         ooHRmZV4Qscdv5xVZcBmxi4nMk+y9sesyNqiBA3hEPC0VeD9GjFT7YJjlDlqifwRwCJO
         UI5n5a59LcTFQVLtpUPh9W1uw/GnQSMK8naLk8ronUTod7HJnbxtsDBkYnpQtv4QVFfN
         AonQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E18YeH9j5pYDm0S+51zixdSnTUuNjQAEkE/DfSY2CHs=;
        fh=zAH3wti2V2d9yD+5Li5u86Mk8ib4CuG+Qo3hSBcBChU=;
        b=JAA+jtGpjs3Hd6jmXRXOyNkWOfh8C0AdNyg2oZksESfOK0jtJVjvFB5DK/BbUsca4c
         Xfbzzwd/Eb4VhepPE4trtBd+8Zu74yV4NBg1Gj/szZFTKVnsCI25f10NxSygmRB3W8fp
         Pa5JJm0rUmJ2f2hlSbSpuS+TIV4cxFHXWBuBAR559VgNCO4jBo1SEuVaWGvOb8IdfBoo
         IpfcKJy/ywHj7S/x6trC3ZLEztMDcxdwoqLnVh+4bq54wBqRpkeWKITqqNDPqRMjtbvg
         rYUJKkI2cfikbIvnx3yXquUTDxvLLPgeSJrtSWbYhfYnblWQqQ1FO5T2YMM1/dJn+plo
         2ZaA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796286689; x=1796891489; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E18YeH9j5pYDm0S+51zixdSnTUuNjQAEkE/DfSY2CHs=;
        b=lVxbCb/089g0yFYW3PjxEJygq6HTXsWvw9uA4i40sFM7deXLyrLlPR9QbSBDtuFsaN
         +IqJQrmvsaoAA80XxfcuKJi7ArrNf5oJPe/wmoQo92pntTjO8kcviP1nMHkJyO1Q6Y5r
         l4ftWE5x08CcBNu07c46v9MHaEidZjk8nZd+osx415qoWu958/ISHTf9vzqBkTU0kVtJ
         V8QFGPNOu6csgFmhIoyq8VLypUEPXHkFIT6lcjsH5yYi9avjcwufQkpTgUkifJ7RBwa+
         MrNcQ+hcXBfyzFEgZdkpmIt+EHeTOwLXP/tHYoKcmXMSkvZQiDFEd2Fzhq7unY12ZmTE
         3SGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286689; x=1796891489;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E18YeH9j5pYDm0S+51zixdSnTUuNjQAEkE/DfSY2CHs=;
        b=Y9EsM1Inq6bA/lR9ItE5mdE5jWE4d0iZlEXO69C7LfhWfuRkEXV5ketQevfu/geOI0
         v/GK6VuzqdI3NNq2HwiybdvZRVZ7xum2TM3Z/ygDUu5WJMCWK/6r7XZa8iBmy8TA+v+A
         OpNHQvO7adRs3UxLh8ygVW2d2fBldrAoftoID4MHPYz0Srk/hcRj4x8vh8mA2vel1pOT
         4D34lukM5nqQHZX6QV/gamsYV2wjIy3nqEamjQLpfUhxHDS6MEVNRz2QNQNexQSDgczZ
         8AoFp51Gby3OOYVbusqkRGYDah8zjyX9aUM+uN3Dcul7rCkLwmoua9Gx8VNcAt/fp79L
         2vmA==
X-Forwarded-Encrypted: i=1; AL+hErE85IFFXyecUVEa18Mn5HqXcstXi852yTx4ZRpKI78yyWxkDiW+GWpm+nCENGtzXrnvHlE=@lists.linux.dev
X-Gm-Message-State: APuU4Z8m2NFDmhOn8gUCHp1Gef3SxQv2yqL38GYq5I3bEvGm5w+tPN9a
	pFw2k2AbCE+chKVlXElldBcXkxXF287dEKYi/WAJrJszRJJtjn11Px5wtlJh90vfEk4UfDFSlt8
	Sps/jgxnrdEouq2Wee5wPDte+9Sgvh/A=
X-Gm-Gg: AZFdTZfd6UlY2v/5Tr3ZRRCv6G/gbPMpPDV7Sl5p7kx/H9b/jRX7L/tQVn9XBZwMHtv
	P3Gh7stFqVn7zJU1FgnrbaSFUhA4EkYAZPM2fLTlCDmrVha8UoEKjeKEYbcASx9RZgurZaBDv8d
	Kt622jqfwL+dXLNIeEJzCaNvXgpkEb7Lo+Yr4P4r/qC6iolhw/msyyGbCg7Yo8/R+A9uXhF7R2e
	/7MRqb6C2I8i6KVSYOBQVxcJFecr3tgpOzLqHaZcYDOMQyW0+q20sejlRAf4vWOSY5LS7DYlsEr
	BkxfF1FEPPRqw94GEouaMQoL+20vjhaOwqMKFZErKaj+MnaIII19e+25fuVFVwO0Ouw7mEo9U7x
	HrcyKBJ/kJBdAMsNv0jFA6Z0Z1xszYo7inJYiNxGPXtWpoW5toThK/a8mUgBaCgJDKe0iqtLzud
	uQJiRua9k0qCx1kwTl97hGLXz8GTj0OQ==
X-Received: by 2002:a05:693c:8951:10b0:386:b4a1:d92a with SMTP id
 5a478bee46e88-386b4a1daa3mr32888656eec.1.1796286688623; Thu, 03 Dec 2026
 00:31:28 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123150224.199601-1-clamor95@gmail.com> <20261123150224.199601-5-clamor95@gmail.com>
 <sashiko-outbox-229503@kernel.org> <20261202164246.GN43081@kernel.org>
 <CAPVz0n0xfz56ok_5qZFCa8MSK=zf89_ZiPFZWh7m3Z78CJeL6Q@mail.gmail.com> <20261202201427.GG98551@kernel.org>
In-Reply-To: <20261202201427.GG98551@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Thu, 3 Dec 2026 10:31:16 +0200
X-Gm-Features: Aa3M54pyjCnjgqTtHQXCWYUQYw2AJrOnNZ75URj9tC5AVEVRTW1snRlu-vzl2m8
Message-ID: <CAPVz0n3wKOYJXT08LxTtr-8+hXEzwZJss_NPUie5m279+95_Rg@mail.gmail.com>
Subject: Re: [PATCH v6 4/5] mfd: max8907: Convert to use device managed
 poweroff handler
To: Lee Jones <lee@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 22:14=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Wed, 02 Dec 2026, Svyatoslav Ryhel wrote:
>
> > =D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 1=
8:42 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > On Mon, 23 Nov 2026, sashiko-bot@kernel.org wrote:
> > >
> > > > Thank you for your contribution! Sashiko AI review found 1 potentia=
l
> > > > issue to consider:
> > > > - [Medium] mfd: max8907: max8907_i2c_probe() drops
> > > >   maxim,system-power-controller check
> > > > --
> > > >
> > > > commit b8bc64d186feb8ec318721e193d4a0bf70c6eebf
> > > > Author: Svyatoslav Ryhel <clamor95@gmail.com>
> > > >
> > > > mfd: max8907: Convert to use device managed poweroff handler
> > > >
> > > > This commit replaces devm_register_sys_off_handler() with
> > > > devm_register_power_off_handler() and switches the DT check from
> > > > maxim,system-power-controller to of_device_is_system_power_controll=
er().
> > > >
> > > > > diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
> > > > > index f1cabb666d8ed..5d17971a8e9ab 100644
> > > > > --- a/drivers/mfd/max8907.c
> > > > > +++ b/drivers/mfd/max8907.c
> > > > > @@ -189,8 +189,6 @@ static int max8907_i2c_probe(struct i2c_clien=
t *i2c)
> > > > >     struct device *dev =3D &i2c->dev;
> > > > >     struct max8907 *max8907;
> > > > >     int ret;
> > > > > -   bool pm_off =3D of_property_read_bool(dev->of_node,
> > > > > -                                   "maxim,system-power-controlle=
r");
> > > > >
> > > > >     max8907 =3D devm_kzalloc_obj(dev, struct max8907);
> > > > >     if (!max8907)
> > > > > @@ -241,12 +239,10 @@ static int max8907_i2c_probe(struct i2c_cli=
ent *i2c)
> > > > >     if (ret)
> > > > >             return dev_err_probe(dev, ret, "Failed to add MFD dev=
ices\n");
> > > > >
> > > > > -   if (pm_off) {
> > > > > -           ret =3D devm_register_sys_off_handler(dev, SYS_OFF_MO=
DE_POWER_OFF,
> > > > > -                                               SYS_OFF_PRIO_DEFA=
ULT,
> > > > > -                                               max8907_power_off=
, max8907);
> > > > > +   if (of_device_is_system_power_controller(dev->of_node)) {
> > > > > +           ret =3D devm_register_power_off_handler(dev, max8907_=
power_off, max8907);
> > > > >             if (ret)
> > > > > -                   return dev_err_probe(dev, ret, "failed to reg=
ister sys-off handler\n");
> > > > > +                   return dev_err_probe(dev, ret, "failed to reg=
ister power-off handler\n");
> > > > >     }
> > > > >
> > > > >     return 0;
> > > >
> > > > [Severity: Medium]
> > > > Should max8907_i2c_probe() continue checking the legacy
> > > > maxim,system-power-controller property as a fallback alongside
> > > > of_device_is_system_power_controller()?
> > > >
> > > > of_device_is_system_power_controller() only checks the standard
> > > > system-power-controller property.  In commit "regulator: dt-binding=
s:
> > > > maxim,max8907: Convert to DT schema" earlier in this series,
> > > > Documentation/devicetree/bindings/regulator/maxim,max8907.yaml keep=
s
> > > > maxim,system-power-controller as a deprecated property rather than
> > > > removing it, and commit "mfd: max8907: Remove platform_data based p=
robing"
> > > > notes that external DTBs may exist.  On a board booting with an exi=
sting
> > > > DTB that uses maxim,system-power-controller, max8907_i2c_probe() wi=
ll now
> > > > skip registering the power-off handler, leaving the system unable t=
o power
> > > > off via the PMIC.
> > >
> > > Do I assume that your silence means that you do not agree?
> > >
> > > I usually like submitters to at least acknowledge the warning.
> > >
> >
> > Literally in the commit message:
> >
> > "There are no in-kernel users of maxim,system-power-controller property=
 and
> > all new users will use generic system-power-controller so check for the
> > legacy property can be removed."
>
> Interesting that Sashiko didn't pick that up.
>

"Based on manual sampling of Linux kernel reviews, the false-positive
rate is under 20% (mostly gray-area concerns). As with any LLM-based
tool, Sashiko's output is probabilistic and may vary across runs on
the same input."

Even being quite useful, everyone using Sashiko still should take its
reviews with a grain of dubiety.

> --
> Lee Jones
