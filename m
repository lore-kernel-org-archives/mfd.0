Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796460254;
	b=41DOknehcyMadEx/JxwDwWHEcDsnTXjKBryuSyTF78fSQYQmq96BHI5/3vGslsuedy+9
	 84z71E+TNm6Dn8/oC0sH7dHVuCPhqF1YZkx99HpC++0qiki218NmaQGZmT0gkpA61qGaa
	 vCPHp0Anrd6fcOwC4Iujt0buMn69fzO9hePepq+dqpzYinPSBsLTSxH124rYzrVynfA9I
	 6wY9/XET0tm8SmvaXHleKaHsjZmL1WidOiib+czVk4zBIfg+h34svml3serut/HlAog4w
	 kwjTe0QGqyKlsWezi+JpLUs6hSpWvkYG8F3Js5FTJktqo4QhsezX1ammqE2kGagYwiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hzpenVGSg3RAREEkakb+yFRK3yQ7NLsWp1I5UNvthjs=;
	b=oNBgJXDyp62ePCIuQwBumrxumj5svPJ/35iaIiBcjcxo2FYZDZ+U1nT7CXzpR6RUffwb
	 5fv/7P6iUFsIbDgV8exwqXolHiOKVqocdhRDoTo1qMMEUGDcPqwXui5SA3PHGDtaBXDzC
	 T1Av4KVmfiiKDF+QJU1CN9jZdHgTFdEhM4swmpFFpODOVlu0jx5Fs8ZhWRSEAgQKKl2cY
	 V4ewmJD9g29oF1TofExFSE4ZY9lWlBmgPJVumYHZ+gqAq97srAqK/vYYLyffrFe7Ch8J/
	 oQMa5jJqbvvFLImpTiSS0nKkveRPMgUAvEn0mdufLkgNwME1dNePvsyl1ODQLhGKrpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XJ74ZZgm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68747606A32F
	for <mfd@lists.linux.dev>; Sat,  5 Dec 2026 08:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68747606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XJ74ZZgm
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso2728904eec.0
        for <mfd@lists.linux.dev>; Sat, 05 Dec 2026 00:44:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796460253; cv=none;
        d=google.com; s=arc-20260327;
        b=W6TPntQkUaueSbeZL2+Sr1kNU9uHiX+jJEoXcfp+5RW/ZTjHA9Nbxj/o41WUFLIX8P
         gCC/kkOsGbIioR30F3YBAZiK1OML7j5KPe+X7EfpWRkPg/t+oubOSv9Pfr1lKOYa1zt6
         EPNp9LKZLZZI2jCCqAi2NfHxCFVTf0ngsrC4ql9gbxrHQAMrk8EFak628523NB5jo/J1
         2UbCxrBAnKR0KeclXiBzVm/sSqJdT8C61TRgaDA/MA9j1zbUnG4nxAbmRVt6OCWE8skU
         Ty9PnrssmCjgJANyr/0tGZMRMrsuLSQpq9Q4v8V4pZU+O/gy6op72qNPqcMY08XZPYpY
         4tqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hzpenVGSg3RAREEkakb+yFRK3yQ7NLsWp1I5UNvthjs=;
        fh=CghcLi7feLbB5YpS2p5YDR+2v+6ol2BHutIbbX54xPE=;
        b=duyGxUd7BVLgDHchfWcGA0Zlu4uSJywULljH63hA1grIMCoYab0yjT3ZL8PYzWMiYe
         nOD6iSnBRgs56FC2hcKBj3w576MHnTVQyUZntLQmFx40RZJKpMvhc9DKstsgDp0yF83w
         TGzlixP+m20MlgcyGRXo8OCnBac9iz7JU7jIZu8cmHa3ItGtO6ozaIvo1jPBWqASDXWm
         KHkhQlpV5lcQVyjZQdILgsV8/3Epb2xsCG5jT/GxRfTCKm0FV+HKh04+ErBbVrNBflW3
         8h8m5bTnsw0jN8u74V8nwEmKfc6et8oNzP/EVS2rwrb2oXLwinPLOLqwrpQkDTQD4nUP
         Ixhg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460253; x=1797065053; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hzpenVGSg3RAREEkakb+yFRK3yQ7NLsWp1I5UNvthjs=;
        b=XJ74ZZgmtTEMuMVQsJ55Peoal8cYaQd2gjpbWAJA/6jquyVqos/0VNuBQ1OlXbpUzE
         XVDyNXW9g1GS83DdL6QIBw5f1/8h/DfbZLLkuG1sfEjs5d54oypRNb6JuZo3o6d7n7On
         LfsczV/+li/H5yv+92MRX4JH2Y6Y3Y8nFyNyo5ZymMTFGEwb6iYa9cC5YPvPr+KxIqoG
         NuQXsIuRs9C+98ZoXkPEVhCH9ECAejbtbwwbo289TrTUTIURu+2yPEpjhOfKjTF4o9PV
         77tD+8dGVt0LFsjzXsTp+mB1FlPCZtQPGWN/Jva9Ybd+I8h3skcd1KSRIobL14/Um9b1
         6SEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460253; x=1797065053;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzpenVGSg3RAREEkakb+yFRK3yQ7NLsWp1I5UNvthjs=;
        b=sJErIrPgBG4JnVzEJB+zPK5kdNYOFkOF7SC+Iaom63jS6Qic8aA69zlQ6VC0lAg2YR
         qAJRMnumcYzVBnQ0EntcL8V4tLXndqA9PvDPuvcS+o7/e7kJIu4PMHVMHnHC/evPWu39
         Tv/WZmfB6XHlKAatgfhg3RT0+kWMUlDRl3K9Iy+jto2UPLXhyNzLT1WqyCsm9lxQBIle
         G4jN8pZb0eCKiOni9Y4RrGiHO0Nk4DzadQ+ZxC+sn9WqJdWb1cNKKXXTi1we1o9yaKPQ
         ieibjsAeG2yl/uldMUTSvfaFRGv90fNoBrLZ4YMb2rQ5M8r32oQVRS+/8G3qO6BCBUH8
         LZCQ==
X-Forwarded-Encrypted: i=1; AL+hErGbJ0Ns3t8+rxXXfwNQymIr02W8pbdLKyjg9K1t8Zy25xA0MbaC+UGb0UZuFeZTKpcFZyQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uE+5ACqSCYufhfsp2pmSimvOW74Rc7dX1VSzHI+0o/7DLNuXKlm
	PgYHsv/gqCjK3phe7LT4AYaM5nlfePTgIevZ4rkWnFtybgT4IaSTMXhkHE6xfVrA6+ZYbHvAcTx
	YsC7S371gBD95ICTwyykA2tny4a07ofs=
X-Gm-Gg: AZFdTZeZBiuOZroDm5LPaC+udFhr43F+P68vAkOlA5JDqIdgY5GF4UAK7R/5ZsbOZkS
	2QLEojOFRpyF2EhK/5BPj2jwFLsjVelfcB8G1ZqePOLARCwzFHahoaKsF+9fm64TCDk4/YgzRkq
	VRHuJCCGd/vKDqvnLwFLu7yOEkqkL9OjF9eXwl99vu5ekyNpMIUPUXQSnqPcpnrd5eg1vmkyzQp
	+t+RFpCOw0JM4cI4VFBkGm1ZRdarNpA5bdrVBu0xYAWKpcfLWUZ92u8DqzGju53cWRmYsrEEHZv
	S88LNCl7WZdbhB/R/Lfyg+6+AxW4Z1LQdfGlBK2o4lGJZXvm3HMEi7lA8S4DH805ifH1EcwJO5I
	YYlNNqg7RMt+4KL7nHHxHz6mBoI3Q78FN74xJ0bA3Q3/gOM4qTjZPslk4ny3yB9yyTV1+Huf56a
	l3BxjD6fjFiN2K+tl+2V8i+FjHE8OscQ==
X-Received: by 2002:a05:7301:10c7:b0:387:4c27:ccf4 with SMTP id
 5a478bee46e88-38751fe211cmr6070567eec.4.1796460253322; Sat, 05 Dec 2026
 00:44:13 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204060605.20688-1-clamor95@gmail.com> <20261204060605.20688-5-clamor95@gmail.com>
 <sashiko-outbox-249205@kernel.org>
In-Reply-To: <sashiko-outbox-249205@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sat, 5 Dec 2026 10:44:02 +0200
X-Gm-Features: Aa3M54obz-GemfAjNUW0ccutuA1bCu_vYYLX1NLNIYqntBYy7rEpCjB_QKe2-CM
Message-ID: <CAPVz0n2noF_zfce5VEF3iDcQEZkP=cxCSGSi+1TgdgsH_GCaUQ@mail.gmail.com>
Subject: Re: [PATCH v8 4/4] mfd: aat2870: Add support for VIN and IN-LDO power supplies
To: lee@kernel.org
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 4 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 08:19=
 <sashiko-bot@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mfd: aat2870: combines MFD and regulator supply changes in one
>   commit
> --
>
> commit 2458ac83db273f6f53662923eee50f2fd8a3f3f6
> Author: Svyatoslav Ryhel <clamor95@gmail.com>
>
> mfd: aat2870: Add support for VIN and IN-LDO power supplies
>
> This commit enables the vin supply in the AAT2870 MFD core driver and
> wires up the in-ldo supply for the AAT2870 LDO regulators.
>
> > diff --git a/drivers/mfd/aat2870-core.c b/drivers/mfd/aat2870-core.c
> > index f5409dd91efb3..9017960ee73b1 100644
> > --- a/drivers/mfd/aat2870-core.c
> > +++ b/drivers/mfd/aat2870-core.c
>
> [ ... ]
>
> > @@ -307,6 +308,10 @@ static int aat2870_i2c_probe(struct i2c_client *cl=
ient)
> >
> >       aat2870->reg_cache =3D aat2870_regs;
> >
> > +     ret =3D devm_regulator_get_enable(&client->dev, "vin");
> > +     if (ret)
> > +             return dev_err_probe(&client->dev, ret, "Failed to enable=
 regulator\n");
> > +
> >       aat2870->en_pin =3D devm_gpiod_get_optional(&client->dev, "enable=
",
> >                                                 GPIOD_OUT_HIGH);
> >       if (IS_ERR(aat2870->en_pin))
> > diff --git a/drivers/regulator/aat2870-regulator.c b/drivers/regulator/=
aat2870-regulator.c
> > index c2d67f99498e5..aea9a5526a110 100644
> > --- a/drivers/regulator/aat2870-regulator.c
> > +++ b/drivers/regulator/aat2870-regulator.c
> > @@ -105,6 +105,7 @@ static const unsigned int aat2870_ldo_voltages[] =
=3D {
> >  #define AAT2870_LDO(ids, match, vsel, vmask) {               \
> >       .name =3D #ids,                                   \
> >       .of_match =3D (match),                            \
> > +     .supply_name =3D "in-ldo",                        \
> >       .id =3D AAT2870_ID_##ids,                         \
> >       .n_voltages =3D ARRAY_SIZE(aat2870_ldo_voltages), \
> >       .volt_table =3D aat2870_ldo_voltages,             \
>
> [Severity: Low]
> As reported by Lee Jones on v7 [1], should this commit be split into
> separate MFD and regulator patches?
>
> The vin-supply lookup in aat2870_i2c_probe() and the in-ldo .supply_name
> entry in AAT2870_LDO have no build or functional dependency on each
> other.
>
> Even though the regulator hunk depends on commit "mfd: aat2870: Convert
> to use OF bindings", splitting them lets the MFD and regulator
> maintainers review and take the changes independently.
>
> [1] https://lore.kernel.org/r/20261126124719.GJ38590@joneslee-macbookpro.=
roam.internal
>

As I have answered in v7 this patch cannot be applied cleanly without
patch 3 of this series. So there is no point in splitting it into 2.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204060605.20=
688-1-clamor95@gmail.com?part=3D4
