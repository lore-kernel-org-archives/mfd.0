Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955951;
	b=drT4DuId0gYW3z7cb99+duyZrPG+UfcSCsgINL7gEct6yzfHumUhmvw3rY5bbwtW5S6h
	 vPh6XLJJrCIssHJkYEJvyoaX2SYOAC0BiMa00nyoByB8GjOZphOvzMt7OyRZsle4idULj
	 /vjbmEevAjOOuqEZFuINJEmwLMRXh5OulpnBnNBO2wFF0O8H/KGMf+ijXy+SApnnLo9N+
	 PvxGVelrYpgcHOMJVzM+JjXhXsLwxQUTBfzLhSfBXt4/KpoulEKemZCkOA02zpsc3Fzzg
	 /XRzqW6KTm2vgF0BDidjUhfQ5rGK9vP9Nob7kNW7oNKa1NLf/b3L+pTfrl3bRdisC0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955951;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=Q8NZqaMNGRnmSvxQ4FQ0cr+sx3SQN13LqbNoijtf6E4=;
	b=CWb41toUhmpfJ/iJiEemLAycexxOzaPV073GeH7BHFz/E/+lkjqYavXiXORjSIZmLO7Q
	 Ib4dWS6TxTevOyzqqT80RsDVt8juAwwX2Iirk8Vfbr+mtxxvVRyTGpCQ3KhV4n+jq0Arv
	 rBkGC6V2562wpMUOt+NXK0sa1KeYuNv2pibxhOx8H5o6ieemYcZJwnZ4wO5AIbL6gQCmf
	 JnHblLBKOU7eOyu9n4nFDliWjc6aPaKQTXHHmQndwR+kLaW8oHKUkstTSgV9ByqQaWOaB
	 ht7Akxgte7hGiUqL7wYmasb02bybMEl9IuuNWtbp01J4N/iXspbwcCifmXG0iKvSMBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Oh0+YsVV;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B17E606A31A
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 02:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B17E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Oh0+YsVV
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so96668b3a.2
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 18:25:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955950; x=1797560750;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q8NZqaMNGRnmSvxQ4FQ0cr+sx3SQN13LqbNoijtf6E4=;
        b=jSGtcrYfEioYqUKK6y3HDBHjWhmlFCY4LijBzq5+/ydO0N9KMVOk9HoFQ6atSIe9RR
         P3JiBGDvuLok6UR6Afmlja5HMOqMCiHUTKqV4Ny3JuUIK8ROmlBf/NLsJaOFiv+aKREv
         5rzQyKpzzZpPvEQwymj9hsKYgsMFEe+JPqpPCMVD13kkT3BZ3LhpDeoyKja3uuciXpZD
         PjAGAeZMTEynfUvBpx+41ndQRhvKfDyw+ZoCT7L+uAD3CFucL4+MiEXcpdpMO2MlYKnC
         Miwwjw5cSXNa87ULETRjWZNNT275qT8hgfgFK8sNMqumXgaN2Yg/Qr2T5QqqtYvDJX5V
         ZlVA==
X-Forwarded-Encrypted: i=1; AL+hErHhv+rnv6f8btUFggGbnsJ3eRmvCkDumoHX9yLfcBOrv1PBcvwuDCiSlsQysRKXY5a0l3I=@lists.linux.dev
X-Gm-Message-State: AB4q+uHPMZflyXR1r7sQr9cRjS+y9B7eiSt6Sd6kWU1XYS8/HQSk6ujA
	s7KXE+ksfCMCiMYxsjYrHFJD2bjTpj/WSEc9qclYj/GPDWu3Rhkxm5ht5rE/KPhNeTpCnDwREVc
	0ek0L3Obplg6Lpt/GLxONvmrKNPO28uFO0qTIGKT2bmeNVZytoj2gmAm2aFqjSDlEBMpvyyEEox
	EzaNxRF2W7Nv5VsVne42qqg22ybNOW4WDPFPX/lehiWJsIBnuGuPb7P5bQTdre226wWBw3rXenS
	YZTkQvn
X-Gm-Gg: AZFdTZdjaLT0vUDNQJElBebGR5bar6w3UsfoAzFYLpne2T0A6OQouM6cRgNTzA7HNOP
	Jp0y1YvT4iDQhgzTFFWiJfaT68FJgfFbuQVpNnzufomvqjqOYBUNRxIdaVH9Kh8HkZn4PLGD8l2
	DRD5Yv7EWjHr1WDfGvHPmEjOTjEjGoNO749ncRd93ykR80lGK2ky/46Rt1obkJCBE0qcbgVEPgu
	N0knFhDRuaxZ8Hm8BqBWMixTXwT0wNXhcCJIe3LNCmUVcTlVJJnTmvJhS2zNvZrhAnhTiVmyaSO
	BTKcoZI6R4X7w0rvv/EqIaVSlSaKn0a3jMu4vK8p8qK9FWnmpd1efx3eRX1VtFdKQRZ2T60GL6Y
	z2b76IqPM0HSFHNjBLE4kYKOXtfvjAW173Ob3uzsqnPxaaIeY3COA8VmWz2S7ybmmY6wb4CIzxu
	MhCkAk6ZrEq9/u6Wq1j679X6eFDAFCWK3/cbKzWm0=
X-Received: by 2002:a17:90b:4c43:b0:3b3:a74d:f848 with SMTP id 98e67ed59e1d1-3b8ba6d5646mr723840a91.15.1796955949494;
        Thu, 10 Dec 2026 18:25:49 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bf38f7a4sm310133a91.6.2026.12.10.18.25.49
        for <mfd@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 18:25:49 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b7560321e0so2014487b3.2
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 18:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796955948; x=1797560748; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8NZqaMNGRnmSvxQ4FQ0cr+sx3SQN13LqbNoijtf6E4=;
        b=Oh0+YsVVScpscy9AORFpEBufYO4qPMqyj0HUvqoluFNfXv6CB8qMvIKYoR82EEEO37
         M9oq67vDcQSf2HZH0zJmDjWLPyHWHnwvkf9b94KVFMoROZR+Hbf8M74zajZxuoQ5ogAY
         xCICbjfZOPpSryN4v16HfS32/xm+2yWpFuCvI=
X-Forwarded-Encrypted: i=1; AL+hErHM3b3Dcb3GqrnGIPNTSY2wir7iQlCzdLcGoW6rPatSY3YtsB5jmLtqEoxnfcy1JR4qWj0=@lists.linux.dev
X-Received: by 2002:a05:690c:c513:b0:8b7:5954:a729 with SMTP id 00721157ae682-8b75e981aa6mr7854987b3.2.1796955948498;
        Thu, 10 Dec 2026 18:25:48 -0800 (PST)
X-Received: by 2002:a05:690c:c513:b0:8b7:5954:a729 with SMTP id
 00721157ae682-8b75e981aa6mr7854907b3.2.1796955948117; Thu, 10 Dec 2026
 18:25:48 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-3-wafgo01@gmail.com>
 <CAD++jLkM7FfaDj2SMDYO=_Q2DJBTyhjBmpZ3cVnYwTJtSVJgwA@mail.gmail.com>
In-Reply-To: <CAD++jLkM7FfaDj2SMDYO=_Q2DJBTyhjBmpZ3cVnYwTJtSVJgwA@mail.gmail.com>
From: William Zhang <william.zhang@broadcom.com>
Date: Thu, 10 Dec 2026 18:25:36 -0800
X-Gm-Features: Aa3M54qey0sLcFV6Q51KX98vOTed_fQ7DozfbrlST7aromNAq6ixBZ3o-cRUPug
Message-ID: <CAHi4H7GmEmaPwHnyWZZTF7xjt+rLzxRu=xnoM4boCWkEc=Sc0g@mail.gmail.com>
Subject: Re: [PATCH v3 2/4] ARM: dts: broadcom: bcm47622: Add TWD and MDIO
To: Linus Walleij <linusw@kernel.org>
Cc: Wadim Mueller <wafgo01@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000000aa410662526943"

--00000000000000aa410662526943
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:52=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> Hi Wadim,
>
> thanks for your patch!
>
> On Wed, Dec 9, 2026 at 9:06=E2=80=AFAM Wadim Mueller <wafgo01@gmail.com> =
wrote:
>
> >         axi@81000000 {
> >                 compatible =3D "simple-bus";
> >                 #address-cells =3D <1>;
> > @@ -126,6 +134,19 @@ bus@ff800000 {
> >                 #size-cells =3D <1>;
> >                 ranges =3D <0 0xff800000 0x800000>;
> >
> > +               twd: timer-mfd@400 {
> > +                       compatible =3D "brcm,bcm47622-twd", "simple-mfd=
", "syscon";
> > +                       reg =3D <0x400 0x100>;
> > +                       ranges =3D <0x0 0x400 0x100>;
> > +                       #address-cells =3D <1>;
> > +                       #size-cells =3D <1>;
> > +
> > +                       watchdog@80 {
> > +                               compatible =3D "brcm,bcm6345-wdt";
> > +                               reg =3D <0x80 0xc>;
> > +                       };
> > +               };
>
> Is the watchdog really inside the timer like that?
>
> Other BCMBCA platforms do this:
>
>                 watchdog@480 {
>                         compatible =3D "brcm,bcm6345-wdt";
>                         reg =3D <0x480 0x10>;
>                 };
>
> There are indeed a timer at 0x400 as well but no-one
> bothered to register it yet.
>
> The Broadcom people should confirm whether the watchdog
> and timer are really related or separate units, because if this
> is better all other device trees should look like this as well.
>
> Yours,
> Linus Walleij

Timer and watchdog are two different blocks in the bca chips.   Agree
watchdog@480 is the right way to define it.

--00000000000000aa410662526943
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

MIIVXQYJKoZIhvcNAQcCoIIVTjCCFUoCAQExDzANBglghkgBZQMEAgEFADALBgkqhkiG9w0BBwGg
ghLKMIIGqDCCBJCgAwIBAgIQfofDCS7XZu8vIeKo0KeY9DANBgkqhkiG9w0BAQwFADBMMSAwHgYD
VQQLExdHbG9iYWxTaWduIFJvb3QgQ0EgLSBSNjETMBEGA1UEChMKR2xvYmFsU2lnbjETMBEGA1UE
AxMKR2xvYmFsU2lnbjAeFw0yMzA0MTkwMzUzNTNaFw0yOTA0MTkwMDAwMDBaMFIxCzAJBgNVBAYT
AkJFMRkwFwYDVQQKExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBS
NiBTTUlNRSBDQSAyMDIzMIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEAwjAEbSkPcSyn
26Zn9VtoE/xBvzYmNW29bW1pJZ7jrzKwPJm/GakCvy0IIgObMsx9bpFaq30X1kEJZnLUzuE1/hlc
hatYqyORVBeHlv5V0QRSXY4faR0dCkIhXhoGknZ2O0bUJithcN1IsEADNizZ1AJIaWsWbQ4tYEYj
ytEdvfkxz1WtX3SjtecZR+9wLJLt6HNa4sC//QKdjyfr/NhDCzYrdIzAssoXFnp4t+HcMyQTrj0r
pD8KkPj96sy9axzegLbzte7wgTHbWBeJGp0sKg7BAu+G0Rk6teO1yPd75arbCvfY/NaRRQHk6tmG
71gpLdB1ZhP9IcNYyeTKXIgfMh2tVK9DnXGaksYCyi6WisJa1Oa+poUroX2ESXO6o03lVxiA1xyf
G8lUzpUNZonGVrUjhG5+MdY16/6b0uKejZCLbgu6HLPvIyqdTb9XqF4XWWKu+OMDs/rWyQ64v3mv
Sa0te5Q5tchm4m9K0Pe9LlIKBk/gsgfaOHJDp4hYx4wocDr8DeCZe5d5wCFkxoGc1ckM8ZoMgpUc
4pgkQE5ShxYMmKbPvNRPa5YFzbFtcFn5RMr1Mju8gt8J0c+dxYco2hi7dEW391KKxGhv7MJBcc+0
x3FFTnmhU+5t6+CnkKMlrmzyaoeVryRTvOiH4FnTNHtVKUYDsCM0CLDdMNgoxgkCAwEAAaOCAX4w
ggF6MA4GA1UdDwEB/wQEAwIBhjBMBgNVHSUERTBDBggrBgEFBQcDAgYIKwYBBQUHAwQGCisGAQQB
gjcUAgIGCisGAQQBgjcKAwwGCisGAQQBgjcKAwQGCSsGAQQBgjcVBjASBgNVHRMBAf8ECDAGAQH/
AgEAMB0GA1UdDgQWBBQAKTaeXHq6D68tUC3boCOFGLCgkjAfBgNVHSMEGDAWgBSubAWjkxPioufi
1xzWx/B/yGdToDB7BggrBgEFBQcBAQRvMG0wLgYIKwYBBQUHMAGGImh0dHA6Ly9vY3NwMi5nbG9i
YWxzaWduLmNvbS9yb290cjYwOwYIKwYBBQUHMAKGL2h0dHA6Ly9zZWN1cmUuZ2xvYmFsc2lnbi5j
b20vY2FjZXJ0L3Jvb3QtcjYuY3J0MDYGA1UdHwQvMC0wK6ApoCeGJWh0dHA6Ly9jcmwuZ2xvYmFs
c2lnbi5jb20vcm9vdC1yNi5jcmwwEQYDVR0gBAowCDAGBgRVHSAAMA0GCSqGSIb3DQEBDAUAA4IC
AQCRkUdr1aIDRmkNI5jx5ggapGUThq0KcM2dzpMu314mJne8yKVXwzfKBtqbBjbUNMODnBkhvZcn
bHUStur2/nt1tP3ee8KyNhYxzv4DkI0NbV93JChXipfsan7YjdfEk5vI2Fq+wpbGALyyWBgfy79Y
IgbYWATB158tvEh5UO8kpGpjY95xv+070X3FYuGyeZyIvao26mN872FuxRxYhNLwGHIy38N9ASa1
Q3BTNKSrHrZngadofHglG5W3TMFR11JOEOAUHhUgpbVVvgCYgGA6dSX0y5z7k3rXVyjFOs7KBSXr
dJPKadpl4vqYphH7+P40nzBRcxJHrv5FeXlTrb+drjyXNjZSCmzfkOuCqPspBuJ7vab0/9oeNERg
nz6SLCjLKcDXbMbKcRXgNhFBlzN4OUBqieSBXk80w2Nzx12KvNj758WavxOsXIbX0Zxwo1h3uw75
AI2v8qwFWXNclO8qW2VXoq6kihWpeiuvDmFfSAwRLxwwIjgUuzG9SaQ+pOomuaC7QTKWMI0hL0b4
mEPq9GsPPQq1UmwkcYFJ/Z4I93DZuKcXmKMmuANTS6wxwIEw8Q5MQ6y9fbJxGEOgOgYL4QIqNULb
5CYPnt2LeiIiEnh8Uuh8tawqSjnR0h7Bv5q4mgo3L1Z9QQuexUntWD96t4o0q1jXWLyrpgP7Zcnu
CzCCBYMwggNroAMCAQICDkXmuwODM8OFZUjm/0VRMA0GCSqGSIb3DQEBDAUAMEwxIDAeBgNVBAsT
F0dsb2JhbFNpZ24gUm9vdCBDQSAtIFI2MRMwEQYDVQQKEwpHbG9iYWxTaWduMRMwEQYDVQQDEwpH
bG9iYWxTaWduMB4XDTE0MTIxMDAwMDAwMFoXDTM0MTIxMDAwMDAwMFowTDEgMB4GA1UECxMXR2xv
YmFsU2lnbiBSb290IENBIC0gUjYxEzARBgNVBAoTCkdsb2JhbFNpZ24xEzARBgNVBAMTCkdsb2Jh
bFNpZ24wggIiMA0GCSqGSIb3DQEBAQUAA4ICDwAwggIKAoICAQCVB+hzymb57BTKezz3DQjxtEUL
LIK0SMbrWzyug7hBkjMUpG9/6SrMxrCIa8W2idHGsv8UzlEUIexK3RtaxtaH7k06FQbtZGYLkoDK
RN5zlE7zp4l/T3hjCMgSUG1CZi9NuXkoTVIaihqAtxmBDn7EirxkTCEcQ2jXPTyKxbJm1ZCatzEG
xb7ibTIGph75ueuqo7i/voJjUNDwGInf5A959eqiHyrScC5757yTu21T4kh8jBAHOP9msndhfuDq
jDyqtKT285VKEgdt/Yyyic/QoGF3yFh0sNQjOvddOsqi250J3l1ELZDxgc1Xkvp+vFAEYzTfa5MY
vms2sjnkrCQ2t/DvthwTV5O23rL44oW3c6K4NapF8uCdNqFvVIrxclZuLojFUUJEFZTuo8U4lptO
TloLR/MGNkl3MLxxN+Wm7CEIdfzmYRY/d9XZkZeECmzUAk10wBTt/Tn7g/JeFKEEsAvp/u6P4W4L
sgizYWYJarEGOmWWWcDwNf3J2iiNGhGHcIEKqJp1HZ46hgUAntuA1iX53AWeJ1lMdjlb6vmlodiD
D9H/3zAR+YXPM0j1ym1kFCx6WE/TSwhJxZVkGmMOeT31s4zKWK2cQkV5bg6HGVxUsWW2v4yb3BPp
DW+4LtxnbsmLEbWEFIoAGXCDeZGXkdQaJ783HjIH2BRjPChMrwIDAQABo2MwYTAOBgNVHQ8BAf8E
BAMCAQYwDwYDVR0TAQH/BAUwAwEB/zAdBgNVHQ4EFgQUrmwFo5MT4qLn4tcc1sfwf8hnU6AwHwYD
VR0jBBgwFoAUrmwFo5MT4qLn4tcc1sfwf8hnU6AwDQYJKoZIhvcNAQEMBQADggIBAIMl7ejR/ZVS
zZ7ABKCRaeZc0ITe3K2iT+hHeNZlmKlbqDyHfAKK0W63FnPmX8BUmNV0vsHN4hGRrSMYPd3hckSW
tJVewHuOmXgWQxNWV7Oiszu1d9xAcqyj65s1PrEIIaHnxEM3eTK+teecLEy8QymZjjDTrCHg4x36
2AczdlQAIiq5TSAucGja5VP8g1zTnfL/RAxEZvLS471GABptArolXY2hMVHdVEYcTduZlu8aHARc
phXveOB5/l3bPqpMVf2aFalv4ab733Aw6cPuQkbtwpMFifp9Y3s/0HGBfADomK4OeDTDJfuvCp8g
a907E48SjOJBGkh6c6B3ace2XH+CyB7+WBsoK6hsrV5twAXSe7frgP4lN/4Cm2isQl3D7vXM3PBQ
ddI2aZzmewTfbgZptt4KCUhZh+t7FGB6ZKppQ++Rx0zsGN1s71MtjJnhXvJyPs9UyL1n7KQPTEX/
07kwIwdMjxC/hpbZmVq0mVccpMy7FYlTuiwFD+TEnhmxGDTVTJ267fcfrySVBHioA7vugeXaX3yL
SqGQdCWnsz5LyCxWvcfI7zjiXJLwefechLp0LWEBIH5+0fJPB1lfiy1DUutGDJTh9WZHeXfVVFsf
rSQ3y0VaTqBESMjYsJnFFYQJ9tZJScBluOYacW6gqPGC6EU+bNYC1wpngwVayaQQMIIGkzCCBHug
AwIBAgIMPaigUjJ79aI7cqBlMA0GCSqGSIb3DQEBCwUAMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQK
ExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAy
MDIzMB4XDTI1MDYxOTEzNTIwOVoXDTI3MDYyMDEzNTIwOVowgdoxCzAJBgNVBAYTAlVTMRMwEQYD
VQQIEwpDYWxpZm9ybmlhMREwDwYDVQQHEwhTYW4gSm9zZTEZMBcGA1UEYRMQTlRSVVMrREUtNjYx
MDExNzEOMAwGA1UEBBMFWmhhbmcxEDAOBgNVBCoTB1dpbGxpYW0xFjAUBgNVBAoTDUJST0FEQ09N
IElOQy4xIzAhBgNVBAMMGndpbGxpYW0uemhhbmdAYnJvYWRjb20uY29tMSkwJwYJKoZIhvcNAQkB
Fhp3aWxsaWFtLnpoYW5nQGJyb2FkY29tLmNvbTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoC
ggEBALBa4WsRxbnpowbqT9/K1B0+Fmm/xDtPPHKbcdL+yvZ2PemlfcBwapeHvbu53TO6TTBCtmSi
PRi27wH/XHTDMdyL0Org+kxniXue6MSNJvcQwaLO/UQrmgTygBlVGa+Qg9ZFfS00xvuqeYH7tImO
48WiXeu9rgn5KTH0IWP1+R74KIgxJQ+65la+caZvxwC9V3ik5p/LOGA2qS4GEjGuaYF8QKhRTR4h
/QBSktqZLbzVxpjJXrqFTA2BLlYRp9hPhqNxbn46WuLufpMWhFtjUoQi/8fRRWRsMAY0o1J0f+kB
6EI8FoxPTOpvuLRonqHIWMHk5YRnDdqJ3G5Oc8zmV+UCAwEAAaOCAd4wggHaMA4GA1UdDwEB/wQE
AwIFoDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDov
L3NlY3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5Bggr
BgEFBQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUG
A1UdIAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUF
BwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDag
NKAyhjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwJQYD
VR0RBB4wHIEad2lsbGlhbS56aGFuZ0Bicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQw
HwYDVR0jBBgwFoAUACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFHjI7pbQZurVKsSRE/a9
7gUEyVCkMA0GCSqGSIb3DQEBCwUAA4ICAQCFA4fU1GnG8sY7kyUXp5tle+VeWveoWb272jPauU5R
w+udkhVXmnR0Kg7RgkCD00PLTKHNRyegXXDMArs3N9NhO3s9eSp9KjDh+h3WuQWCJH3QBHLGW0qE
fyV87wUtBIy/QsHwO4S8OlOZiXECR7V1EGIF6t3s0W+3UzgYeHL+Ttuhda+2wIVY0EbS0eNH9Vob
4YG17VTBBe7hyobXFpd9d1JGENFzIWncPUshOE0Wv7KlkrRc6aBOpL4p5xO1pHi9h9w8utyHkMoV
nefXixkn5YVHnuV/jbSF/IM4Mlqt0E+n/TRp2c0eR+1AauZKENV2syNBo4aMa0BkmikBjLSnDjt/
TYQdwHNWdV495n71idvueWwTFUhUsnudYcnh42eZENopBOYjVu2WhsffyrNz0hsuR85LriqSuBbf
drd9DMo3DgtfJ7hh4sEAhSw/x/Br86rfLBftZMU02htlnkOI9Tp1QuDsr9+MsqY6AjKeXAy67m7H
TVAZ9uyO9N20yU0p7igESOWKR1ccL1TPA1jrSHK18Y75ot5199FNWeE/UKoDKSML39iPZho9XPh/
/RlsfRFiVOPrI5Gwi4YfIfi0jjEWf310/CYEmA5jrp5gUQSdo/+FgfXLKDFiEHCf5b3B1l70r6bR
WkDCNNacYJWZtSp87i6jmw+l5xx7OkEJ9DGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAX
BgNVBAoTEEdsb2JhbFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1F
IENBIDIwMjMCDD2ooFIye/WiO3KgZTANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQg
D2a+yW4CY/JdI5iGbA6s9MsVaTtoaayjJLDahLb9vUswGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEH
ATAcBgkqhkiG9w0BCQUxDxcNMjYxMjExMDIyNTQ4WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFl
AwQBKjALBglghkgBZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzAL
BglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEAPF9RAecM1zMht/NR5ddEVFFoB9tpGN8tZbQI
1gYAZaz11fpa+VX2MmM2LUUFRP+tOC4Wcol32mpCOuGLigN9PNv+GJ88rGd1sk34iaJ1zgBoOivU
eaDc8w1VMccQ+L4OUy3mxNTA/K3AGtIpFhguj3QXhfCcN9zBmbfC66Z58VD7zAr44iKt0YV9m2Bu
XS0iVvwOIAwtQzniKYI9USQy798cgnfYmZg3QIl1Q+A46wxhI1HmMIPF/IjxmEzZwKUR5WBVEJGm
Qab/Rc9jS0SeRcOb5EkqYjwW9D65ownVAWEoJI2PiKl9ou5ajpVrGc9gp2p+wyX6j3KK7/fcr5cw
xQ==
--00000000000000aa410662526943--
