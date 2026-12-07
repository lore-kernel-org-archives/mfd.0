Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796633429;
	b=pWYPzYAqqpuVwAoTc0cCalXOQoTkRygWaAz+YfFE4i92Qv/heEdVkFtGQ5fWGfnQ1q2n
	 0dYAVA98pgfV02gfxbEPUiyh8LQlYu5Wr/qK7mLypRdIxgioZ70kFNPuWYFGFLGPAQfJw
	 Xh/b8IeAlpjvuUvJsUDyECq6YCsROSU0VX71/R3gzK6YkYaV1P6VfQVcHM+jlBUTc4Cy1
	 0KK+QW44s9Nic9cVdnSz+MU7z2rTAk8oufnUps4l7+K/ksDSmagi8oR1zq7qC2BFcR9ll
	 uoNqsnke72vgrXoZwSk6wJXGAmSu2/lQEk9045fiUCU6EklB/vAHpYm9sgEgwKVT41Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
	b=3KN9fQ3UkZYSoyjR36EWUVDIq9zGAH5f2W2zR4caIJEUq5xWPPIxGzLkwhnPrZEzRT/U
	 DIsxKZuvKUoo3v5x2kQzcqhHQGSEdaugMnTub5eArYFioiA7kcOj9d3LUJhmSLfx+lC2c
	 EGI8YpqH+Wcovx43N06UNYwU/XGo+8lnPsE+Ir5owmubsTMd0AQ+PwOvsZTh/y8NWeTen
	 /WAklOx0bhyf4WXoZg8zP/FykNBl4I3H9gjlMtd2faBMOe2/bBV4PXAiI+IzZsf/llRqe
	 JAzsIDA9M5pU0bJkdHPcqHoM1rrCeOLoR0RCV1OJxOgLSgSUok5AWwpBbKA/EAekgXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FPNfc8fh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A4A606A326
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 08:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8A4A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FPNfc8fh
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c527383d51eso323371666b.0
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 00:50:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796633427; cv=none;
        d=google.com; s=arc-20260327;
        b=U1/JsLAWuiZekqG3u1xtcG+J+p5yz0I9Z5kQkMNT9+CzzXjsoFpyZEslmxg5SRPeNM
         eLMaxSltWFg01c6xaF59YWq9bixI9MkLWHO5Szf3qVPP6xR4IiHSLCe//5uIUd/y5kGD
         iBy4+fjtJr0Y9v3V6xKCDczimqhmCSpS2zHtNkh6vjwjwO/ZJsi3SwErDsaKa60VCq9q
         d1esya2602Py5DeHkSuXJszUeGebqBdUEQKz4zeh+6VuHVBVkyZgLXjfKyG3c6ImpyPZ
         Gqw+XO+9xe6a1V/rebqqB+QctgdOMLR2ot7RdqmKZXblLZy19As0OZVi0VlKZgUPOhv6
         gMhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        fh=DobwrDhEMZvYTzbADSrWX+4xHQzfhPUO0d/zuU1/i0g=;
        b=DnuWmIGQg17uCnJi/PxBDEKSDH3kuHLYdrjNJGxrfwr+TCYHSCBusESb++hLV0IgKO
         /l/F9fdLshnfGLXed8G7kjPiJaAW/1sgTEReeKdRxwLCXsBeQCvmB22zAA520KNetF+O
         21UhKSsbyVmWAvh6ZYtYlEAS3TQdUuIgw+9BJk4V4Kqa1zGRA0FMsl89la3cI1E5Fc9+
         Wek7/FF54V7kSrqDbS/zxPFmHxvpv3IfdwLmtlXO0i/ZCLOAjrarqZig6uXtzXmchfCT
         qSnqTonwibKbabg1KzvWXVlWNhbMANcvjtv3DnoSrY3Bp6mmiNpKMvczNV0N+/WZrDqW
         gDTw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633427; x=1797238227; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        b=FPNfc8fhpGc/54HIrohvKMcZOIHGluc7iPrNa9irFxr837B/KhkLXotIh3tbshR9Th
         RhuLNO9LKH48qI9yT1nVmiMJruWlalXyPbJtDw/8Yx0DuCMUvoAShKtuZVsB/4VDw/MV
         kyJuxB8wr0Vv3Vja8GETwwThUzGBYcBPtRxDwnKSsrrF9oJ6mzFTNlhSfyyqY+W3sEUn
         RPuIrrjziXK1vENKJZC/AM1BjVPdNfqkUhtU6Tc/jPyaKlxNNMHqCAisc1MG7DSx3rQ0
         q8HZT42iSVz3andHMUIPXRkCIFs8c0eE1/jV4zi/fmlrvREV4/u5m3SKbUR0BVJi8JGc
         kJqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633427; x=1797238227;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        b=F5y1fzsWHCWB07ICs0OzpYWQCP5xDccx0xMyp/y9b/rZd0r3tmrT05CbaYHCa1Wn2m
         ABC4Am4MYYuHYvEVZ/KEjFC/TMp3uKAKpXpVvJdLH1HQ2nt6vZE2CJEfHwZfPGHnc3Ds
         sSVy7fgGtFz2Hd28ObC4pTCdjZWxn7Tt2N/7rqN4VfnXk6UQ3RpT7K0pGCxCX9B9BLQR
         YDxQpCM55fwgAmN7MjsbqcoPdSdl31pkvpYOKdIsgUuBZQ/zN9mQ/DP8ycycBJ8+xau+
         C+/mlxKqef/yAJVASFgMcd06v+wIw430/RIikcgpYm23SNQXpXc1dYEpgfSiwbzpUQ66
         80Eg==
X-Forwarded-Encrypted: i=1; AL+hErHm3l21m8podd78xiHj5rABCSdLO//qTTbwjZEZQ/2I3kwpPXTxFQeaZVhogFlbcrzK+rc=@lists.linux.dev
X-Gm-Message-State: APuU4Z/Enum2PQVYSL/M4bMsFTykXvZ9nRI6zul1U+KNHvqqc0bNvN9M
	/UWWGYIgVOUM3gjAecqaHTeQt2TzmXk+Q8o7drupXByi/4T/8QVAcehw98PegUp6kv0wC2iMQWb
	m/O9X873MwG+9GGJUyuGZt1EiXySfC9o=
X-Gm-Gg: AZFdTZdfSNRzJIH2lhsbJRoirZTwzJgt51lPWTir8X4B3rXRMzM2TgeeVQqAlOmzejG
	FAve34JOG5wYR2vpkLjfOHA0eWRGM8yngbQORGYM5lLjCbmInyPzXI29ZdKJ27d4Pb+D2yQXgrg
	pG7NmJCTkq1JnlDoq1FXRqIrG4bzDyXMAN4vYyDxxdKb9ACDe6k80Jfu24pkdos7GaxTDh06iO2
	ikfhmsAzJBOlWkzrb+Sh1Ef49eujQ4hZwCzpK/H7UDH20iSlb45PwzAr9GFbP9+RLHt3V/SWYU3
	H3MUjU9uU66YPdCFWyS8BzyBBOAiBkZstPwnzjHujXufOhn7unXSYsMjbDDp9ZJLtFMi0KtCF2m
	cp/XyMPS949QMriTF4/AMkNxTS0FOhf9dGhwdSgUA0ABsaYecFcgynqYfyCH4S4P1TuieKYlFfu
	bdwBxbCr/F/waFTF7CR74QTwEkn4eMtsfupueDZ4rXolIlWCPcIdX8tpSIsL7EqMDUKn7rEILcU
	dk=
X-Received: by 2002:a17:907:7b94:b0:c51:369a:4263 with SMTP id
 a640c23a62f3a-c5249062439mr847425966b.10.1796633427086; Mon, 07 Dec 2026
 00:50:27 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com> <20261206-axp192-v7-8-0200fc77da53@gmail.com>
 <axTnsH2GJSzR2I9C@google.com>
In-Reply-To: <axTnsH2GJSzR2I9C@google.com>
From: =?UTF-8?B?TcOhdMOpIE1vbG7DoXI=?= <r4nd3l8888@gmail.com>
Date: Mon, 7 Dec 2026 09:49:50 +0100
X-Gm-Features: Aa3M54oAQ7GdoW-zSTzUx6t9FAqrsZHYJ51udLBtsbG5ph7K33ufQIOfrdXSafE
Message-ID: <CAGj8ho2r_pW2Se-NerE9hAyrZ84NmJ3kMouow2s=bUG0ZBN-6g@mail.gmail.com>
Subject: Re: [PATCH v7 8/9] Input: axp20x-pek: Add AXP192 support
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Lee Jones <lee@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-input@vger.kernel.org, mfd@lists.linux.dev, 
	Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, Alex Bee <knaerzche@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes. The AXP192 cell passes the short-press and long-press interrupts
under the existing PEK_DBR/PEK_DBF names. So the driver still requests
both and with press_events_only each of them reports a full
press/release. If you'd prefer I can give them their own names
(PEK_SHORT/PEK_LONG) in v8 to make that clearer.

(I'm switching to this address for the series from v8 on.)

Thanks,
M=C3=A1t=C3=A9

On Sun, 6 Dec 2026 at 05:44, Dmitry Torokhov <dmitry.torokhov@gmail.com> wr=
ote:
>
> On Sun, Dec 06, 2026 at 04:09:00AM +0100, Moln=C3=A1r M=C3=A1t=C3=A9 via =
B4 Relay wrote:
> > From: Moln=C3=A1r M=C3=A1t=C3=A9 <matemolnar88@gmail.com>
> >
> > The AXP192 has no rising/falling edge interrupts for the power key.
> > It only raises short-press and long-press events, after the key has
> > been released. Add an axp192-pek variant that reports each of those as
> > a complete press, so userspace sees a normal KEY_POWER press/release.
> >
> > Set the variant info before the input device is registered, as the
> > interrupt handler now uses it.
> >
> > Signed-off-by: Moln=C3=A1r M=C3=A1t=C3=A9 <matemolnar88@gmail.com>
> > ---
> >  drivers/input/misc/axp20x-pek.c | 29 +++++++++++++++++++++++++++--
> >  1 file changed, 27 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/input/misc/axp20x-pek.c b/drivers/input/misc/axp20=
x-pek.c
> > index a02cdabcf..739da57ca 100644
> > --- a/drivers/input/misc/axp20x-pek.c
> > +++ b/drivers/input/misc/axp20x-pek.c
> > @@ -35,6 +35,11 @@ struct axp20x_info {
> >       unsigned int startup_mask;
> >       const struct axp20x_time *shutdown_time;
> >       unsigned int shutdown_mask;
> > +     /*
> > +      * The PMIC only reports short and long presses after the button =
is
> > +      * released, not the edges, so each event is a complete press.
> > +      */
> > +     bool press_events_only;
>
> Does it still register 2 interrupts?
>
> Thanks.
>
> --
> Dmitry
