Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795968544;
	b=Xzegbd/6k70SHpNMy7g27nbkay5X/GTKXrNnoCNpkbCW5mrxq4sN09YWd7h6JtOoagZn
	 5eU6WVR3Fjt5fFKBn5hx02ZzEuPAYhoOUESA+j5JP/astZVG7IAndjk4ZmAab+CkQbe5i
	 leSfb6KIKtTqFuHbfULG3qR1vOd5irYP1hN+AY3cmsAMoD9p5nWVRse7yScu714C4TR8h
	 UouPymN4KqhQpVQIPAk8y/jXmDVbaRNcmUA6IM+zWf2bpXYa6Efxm4MO1GQ0mxdYzLP4t
	 oEeE9gf+057jSbZdmMGRUIiV/Zjps/Ch1QGwOaZSsf6x4e6myd0IVOUn9W14wGhkitw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OoL7O9Il+RiNeowDNZgZE1LBVnL/P8pLdCmwQkMMG4E=;
	b=IvJY/MSe/0rbuRSZsd8aJwLdExD5WfgvhAEUjB/drh0IdiE77DS55NbekgJ9L+1FFxKj
	 Ptm/sVRah/LMWDrvpKZX8N4pGBc+vp4xr4qVHroNouQLgLSGJVt/JYfa0P1jcgmxe6k93
	 9s2Dsly1w6XgB7Mr/6fKYuFwLcCjlyvFVcUjcK9Kpc3jhuQxVayLeITqajWuIrl4uBRxS
	 y5H0UBSxRMCCHN4iT8/XiSJqjNJcUAwB9tgmE3FUbEB+Zfrf3pTbmEGdCQ7PDxHN5iFtk
	 GP8ujryYBNzPdWRvVPFt5yJHtzA22iBDl3JCD9tq2T5YeTpctaBOoyZ6ECAOElNbbxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSU7Z8PM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D3F0606A32A
	for <mfd@lists.linux.dev>; Sun, 29 Nov 2026 16:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D3F0606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSU7Z8PM
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3866a784546so13629590eec.0
        for <mfd@lists.linux.dev>; Sun, 29 Nov 2026 08:09:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795968543; cv=none;
        d=google.com; s=arc-20260327;
        b=ABbZMtMD6U/66vqz/bBQTJ1CZk/Yie59AQvyzQcClxaYxnOc+/JXmZSOsBeVBHeihc
         4Dl50oglncwzORwAinadsfJQperpbgQaqnQ16OrsDlpOAW7jwVqCWDgWETcq7qkPhO9+
         HKRGFGPJ+hEkdQ6DtvXfNDBiLS/ZAB3viggszRNbQey9ESmNiTW6eaF0osr2k6vrY4aW
         NZLv9Y5dMwuzUzQdk/B3CJ28BZMPFltbzHmL1B2hnbTKsgWBGyiCuN6a1JWw3atZilwZ
         qjgBk6Fyhm4yrAkNwup9eoiqp5gNNq8zgcCMwHnfMx1NGbsNxOnRdormD6aiDysYpGFv
         0KPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OoL7O9Il+RiNeowDNZgZE1LBVnL/P8pLdCmwQkMMG4E=;
        fh=yiu3OEvnZ7A95SbMYQOeZ0jEQBq85Abn4CPWvqMxuWY=;
        b=edsxRzal9IES5aTboMBfvmnH6Rzpt7+r2HR2v4FRv+d1GxHnwaMTQNz/LRw2fH05Aq
         3evQUBaAKTPBYo5laqhfnZuSr0QqRv023tFBzTQ61/y0hrqRUESSNHcLLUZUdvlE8Te7
         DXF/UYiHUlWwwyH/7OUQADnuAbwXZCm5AHn7fNnHJ1yMDUrwP/Tos36+9vFpH1NxOrHo
         gQl6xKBy3IDHTbDcee7KBzG8E40nMsJA8x6bibDs57h90hl9eT7ZGhlp/uhp+yrqbc6y
         WARUjcgqWiGfLDcvjAyfKBz5cUunis0N3O/3YXRoINIwyrb2fikFI5Bny7kuub2M4Rwa
         buTw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795968543; x=1796573343; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OoL7O9Il+RiNeowDNZgZE1LBVnL/P8pLdCmwQkMMG4E=;
        b=fSU7Z8PMcKimpYivZmQYXmu0TT32w26PFajcv9OU8uOZfAYmwYJCrwsDKUPHM0dQ+B
         jkO889oaplln7GQ36FwrGsuSx4Emx6Av8041ar5oYTBnY3q0aUamk9hTyRvRC2/3Jdgz
         GvaVh3pxw6/xZAUT4NuITYbJ0IYhncqlcAzIGvP/FiVeoB29ydQnd8Kjvh/oGXvyyL03
         HgAaBzBDaVG2MLGnuM19q9LqzGS0W3YbNpAmCPlc4Is/rhxPSpPT9c+x2MS/07W7pSka
         f8dldSGVmFylVy7XOQ6afKVM45NLOqQ8KrZ+r+zSQBFfHLQhEjxuO1CdQlEpYpAj2/oJ
         sCGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795968543; x=1796573343;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OoL7O9Il+RiNeowDNZgZE1LBVnL/P8pLdCmwQkMMG4E=;
        b=j1vaXAGG6JtRdvPvj6nzrOKTCrjlzjY8tNhZKXCYsUTi3jNcZfR23OiNvXmQIM97Ta
         /fWd7aYZ8ZKhsUPXkBdygj5dP/PLa7dTBr9HL2vGICbnGZ5F42kZcIe+gaIVcoA4cOv2
         xx0XpNVRAMd9t3keeaHicR3aIOmJtpTqG3CNHT45Ic3FqHiX1rIr/rEolQy64qf06ToR
         D1lrH7W1QYQlSwR2Z6nJ/TObFYvehbXA1vi67lpsObBW+QjuABlKN5fBlPMyp92u4P7y
         uyQapYN7AOpJTfTMy0VRUZipjNXIXhR38eFXn3bf6hXNrY4qRkIeX7Xlnh8ojAayiw9E
         u7Kw==
X-Forwarded-Encrypted: i=1; AL+hErHIO9iI/Q34JMJ0cVJKTDRG8AlbawUVJGouq3QYbpZgXfW2kzk+yF1Lghu4zLJeatsEp4g=@lists.linux.dev
X-Gm-Message-State: APuU4Z+rwowkt44BnJsVfGh4OaawkNoa1rNPJXnoVroFvCSqhAyy2b5e
	1mYRQc2SRzm3QJfxiZP+fiu/jFinjQk4SkPLsT10vHmyamj5FeuKRCZqdWJzS6j4raEu/PCl8Li
	v02hpqm7mja5K10jcmd76hC02YpvcjoU=
X-Gm-Gg: AZFdTZc2CSzKbjoFniFXfNvrr10SpP5DMY84N5e4gx83AexyANcbcxoAylfIQY+ckWZ
	uZMRK52nX9fhfXXQiDJEy56n/JK9+ec8Kj4+Ftvid+HE64eUCf1mVCIdrk7smS8Ww8isd8+p7XV
	deL0YParq+qKIc91pmaWrxfDLt1MmKxpA8XQten+AKfsPn6B+IVOpFHWVBTBnRENTWGrD9i4a7F
	KSPBanVZAHvsPUv3LUtQZOf9WjAsqwV5kgBQtG/s84/Rg15pHrIzzdRAhAdOUGr8j2677bMgiHu
	+aqOqHdBKuaEoXRYH1jRj78bgdvtDTer/mjLDZkUD0CT9AdXqc2iv32nqE1h01gQ7rxsNdYm9vv
	84pCdwZKDrMCqBl31D2Jxob775LaB95wQAT0kAD7o22/ku2uKyTpaFsJ2gfV9QwqpLxv809ws/o
	RoV6ZSz54lGaQCQD2m3PH51rYMTWwMoyR2KFPQy++TgvhrmWVt3vw=
X-Received: by 2002:a05:7300:ce0f:b0:386:b827:de97 with SMTP id
 5a478bee46e88-386b827e2ffmr21003796eec.34.1795968543013; Sun, 29 Nov 2026
 08:09:03 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123150725.212836-1-clamor95@gmail.com> <20261123150725.212836-4-clamor95@gmail.com>
 <awSNc2piI26LgyAU@ashevche-desk.local> <CAPVz0n2yBtFh-TJ13cH8WXtiyzR3tOrbhACyq8MThi_6+7DOYg@mail.gmail.com>
 <awSaBqLabqZ68ak9@ashevche-desk.local>
In-Reply-To: <awSaBqLabqZ68ak9@ashevche-desk.local>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 29 Nov 2026 18:08:51 +0200
X-Gm-Features: Aa3M54qQxLNyiUuYcJAkCNBdXDp23_HAoK0G6LAOhmUfEPNEQ4qx9r6VjUTt1OI
Message-ID: <CAPVz0n3VPNaVmvxZCdTA_CO=fb6Kng-=F5dSWTjS=H_-755M5A@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] iio: adc: Add support for MAX8907 ADC cell
To: Jonathan Cameron <jic23@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Lee Jones <lee@kernel.org>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-iio@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 23 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 21:5=
4 Andy Shevchenko <andriy.shevchenko@intel.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Mon, Nov 23, 2026 at 09:24:30PM +0200, Svyatoslav Ryhel wrote:
> > =D0=BF=D0=BD, 23 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
21:01 Andy Shevchenko <andriy.shevchenko@intel.com> =D0=BF=D0=B8=D1=88=D0=
=B5:
> > > On Mon, Nov 23, 2026 at 05:07:24PM +0200, Svyatoslav Ryhel wrote:
>
> ...
>
> > > > +#define MAX8907_CHAN(_type, _idname, _datasheet_name) {           =
   \
> > > > +     .type =3D (_type),                                        \
> > > > +     .address =3D MAX8907_REG_##_idname##_MSB |                \
> > > > +                MAX8907_REG_##_idname##_MEASURE << 8,        \
> > > > +     .indexed =3D 1,                                           \
> > > > +     .channel =3D (_idname),                                   \
> > > > +     .info_mask_separate =3D BIT(IIO_CHAN_INFO_RAW) |          \
> > > > +                           BIT(IIO_CHAN_INFO_SCALE),         \
> > > > +     .scan_index =3D (_idname),                                \
> > >
> > > Using () means that you expect an expression as a possible input. In =
such
> > > a case the macro is buggy as it will evaluate it twice for _idname. T=
he
> > > simple solution is to drop these parentheses and expect that this mac=
ro
> > > won't ever be used with the expressions in the parameters.
>
> > You have a point but current state should not cause issues as well.
>
> I know, but I saw Sashiko's complain somewhere else on a similar situatio=
n.
> It might or might not complain, better to be prepared.
>
> > > > +     .scan_type =3D {                                          \
> > > > +             .format =3D IIO_SCAN_FORMAT_UNSIGNED_INT,         \
> > > > +             .realbits =3D 12,                                 \
> > > > +             .storagebits =3D 16,                              \
> > > > +             .endianness =3D IIO_CPU,                          \
> > > > +     },                                                      \
> > > > +     .datasheet_name =3D (_datasheet_name),                    \
> > > > +}
>
> ...
>
> > > > +     struct regmap **regmap =3D iio_priv(indio_dev);
> > >
> > > Then logically better to go further and have
> > >
> > >         struct regmap *map =3D *regmap;
> >

So if you want this, then it is better to restore driver data with
regmap pointer in it. Would be easier to read without those **, it
would follow established patterns and if extension is needed, driver
data is ready.

> > This is matter of taste, I was inspired by MAX77541 ADC which uses
> > exactly this approach.
>
> Not really, however it's very unlikely to happen IRL. When you dereferenc=
e
> something the compiler is in its right to do it as many times as you used=
 in
> the code. Hence theoretically (in this driver) somebody might replace the
> pointer and two consequent regmap calls will get different regmap.
>
> ...
>
> > > > +             ret =3D regmap_bulk_read(*regmap, MAX8907_TO_REG(chan=
->address), &data, sizeof(data));
> > >
> > > This is a bit too long.
> >
> > 101 char, yeah 1 char too long, though maybe it is not wort resending
> > for a single char too long?
>
> IIO is tending to follow documentation in majority of the drivers and cas=
es
> which is 80 limit.
>

So wrap everything 80 chars strictly? Just asking to be sure.

> > >                 ret =3D regmap_bulk_read(map, MAX8907_TO_REG(chan->ad=
dress),
> > >                                        &data, sizeof(data));
>
> ...
>
> > > > +static int max8907_adc_init(struct regmap *regmap)
> > >
> > > Why not name it 'map'?
> >
> > Because regmap is more explicit and is used consistently across the dri=
ver.
>
> And messes with the data type name :-)
>

And use struct regmap *map ?

> ...
>
> > >         ret =3D regmap_update_bits(map, MAX8907_REG_TSC_CNFG1, GENMAS=
K(1, 0), BIT(1));
> >
> > which map? bitmap? statemap? or maybe geographical map?
>
> Read the name of the call. This is really silly question here.
>
> > > > +     if (ret)
> > > > +             return ret;
>
> ...
>
> > > > +     /* Check for internal reference IRQ */
> > >
> > > Please, make style of one-line comments consistent ("all or none" are=
 with or
> > > without period, same for the first letter =E2=80=94 capital or small)=
.
> >
> > First comment has 2 sentences, that is why it has periods. Second only
> > one, so it does not need period.  "same for the first letter =E2=80=94 =
capital
> > or small" - have you even checked the patch?
>
> Then make the style equal. Two sentences can be written differently.
>
> And please, stop being rude. Yes, I read the patch, The second part is
> unrelated, I am sorry for mentioning it.
>
> ...
>
> > > > +     ret =3D regmap_read_poll_timeout(regmap, MAX8907_REG_TSC_STA_=
INT, value,
> > > > +                                    !(value & MAX8907_MASK_NREF_OK=
), 10, 1000);
> > >
> > >         ret =3D regmap_read_poll_timeout(map, MAX8907_REG_TSC_STA_INT=
, value,
> > >                                        !(value & MAX8907_MASK_NREF_OK=
),
> > >                                        10, 1 * USEC_PER_MSEC);
> > >
> >
> > hmm, replace 1000 (4 chars, pretty readable) with USEC_PER_MSEC (12
> > chars and twice wrapped line and needs tinkering or looking into
> > units.h), I don't think so.
>
> Because the point is missed? We have tons of much longer multipliers that=
 kill
> two birds with one stone:
> - avoiding possible typos when many 0:s are in them (one can be missed or=
 too many)
> - hinting reader of the units of the used values without even looking int=
o the docs
> - (and reading 1...MSEC is quite natural, without counting 0:s and thinki=
ng how
>    many of them and what 1000 microseconds, after spending time on the
>    documentation, means in practice)
>
> Please, use multipliers where it's makes code better to understand for
> unprepared reader.
>

And may you explicitly say how you want it to look?

> ...
>
> > I would like to hear what Jonathan has to say.
>
> OK.
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
