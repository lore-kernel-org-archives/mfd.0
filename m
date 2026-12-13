Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797144628;
	b=eaKkSGQConBrP3eoj80uiwoTlbSHU6MyPbf+zQXTp6JJ+qPJ26KB8EVIog66PWsbzWiT
	 oCxEPLU9eHjWqkmP5yofkyX+e62jMj573r7HWGA3AcuEreUI+EeJiGBb2JdhZPejPnRwe
	 gnLLy0SPJ/M2lJMTJ4NA7XNMrh9fyoIX8bjsOOXONYqUOBaoTL5WqzHMQhDJie84AAZYn
	 u5UqHxqjKzgQ6zQELg/9QbGOKtX3Nyxk8OYWvk2LSx4ues6pzZ9IP1JvS+VwQ5wGKP+td
	 X14L4KmNibWjRR6mqIjKk7MtkBKT7Ys4i2T3OrRlItduIYK7EPdRdSdTLTv2zHSw49w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144628;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=qQzOwoDZVaCF9X7Nz7NgR3Bn/Ls3zHtdVUldCpJvF3Y=;
	b=xHhGm5+VUZ5ce7vhD7G37gBOAFBisSXkyabSgv6HptZawakhMPmHrAY29Y7oOom/GRKE
	 d97qy+P7vcFlQV1/j/5446VWZg6QkrTUW/IoZ2YDw7oBxIviBIzdrO008fDIgCdwVgGKd
	 Hjk0399BB4OUP3fx7yomFcdpTFV8iZU8z1XWM491htywo5aphp799IYctii9nfg60CtCF
	 ZgCNhpT0sm4J4eGRR+BAitFHOVSjHbjp94Eg00kHAyvG1qzRibqSGWXsSFtgVj84betsi
	 Qz2ZIP02Mo/T4j4lsKkCuRe1DZP3SWF8/sGt1PGpa3epw5XqEePr44qneturz2J8aNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="Cdu/HA3B";
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E56606A327
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 06:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E56606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Cdu/HA3B
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f045b921caso13518405ad.3
        for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 22:50:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797144627; x=1797749427;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qQzOwoDZVaCF9X7Nz7NgR3Bn/Ls3zHtdVUldCpJvF3Y=;
        b=fI5mEEikJdr88z4c+cNVhB3jxbqR96mKFPEi5jpvTr3kA3rffLda/RLISxV/er7+qH
         uPM3osFxwaVhTNwPZmnrK6H9I3JxSiMMm8aTKy/Z59rS+EG6JFIBp1Rvkff5oZuzmKdj
         kGA88d8UpbQXzgXQof/rzyw/TjLqF3pTRh5U3kiydjOxBcsezBPGGuGetA+l++QCuNB9
         ASoYYBetC7yHKelFP8DEus/7GMhXLt+I9vi45ES3a8MpiL2iFatpZuRPcUxPex+XG7FC
         6FgW3wNhxPvGjvJSYg9pQoNm027Ogx4dLGglvMmjyqJBKdGjkb4JdRxo8FI5+8jWudJn
         KXuw==
X-Forwarded-Encrypted: i=1; AL+hErHjsnKBXzBzhR39X0+nOMqCyZIBUla1lFb2YBOpFHhzSHb1+TKvLLqA9VVykOAynYcUAl0=@lists.linux.dev
X-Gm-Message-State: AB4q+uFn8JtB0IK/5tXsmdE67+EdNuB7uUkrKFq8p+uBnHcGjGQwGwZe
	qAI92MLlhqXWm46CIXexW4pcQSjKnclvbjQOhhQWXhyV1org5MqZdjd9wzdDjBHg1Gc4bD6cHaH
	u0v8x4Ub4bvx7GvE/Kc7mHt9YbuBSoNd+/1u5akVizzvWvCsR52CGLzNcQ1uY2AkXS89d38ovs7
	ytFi+wAknBLf/390BUyrnGol5BXR5xeWF8jMRwlCF1SQht00i+ZNeku5eB5vePMUF3iHUXdDnKy
	UTIpKF5
X-Gm-Gg: AZFdTZe1aGK3Lzzj503X/EBYWT4S8lu6iPvyIHxhNyWVEviMLkb4Njk9nDDYj+NRDKq
	bcjbEF1Cv8l7P6ELurG2MZnuVolqgKiBooX7Efi3KABKMpA4FomOhVsjciEqD/+agPtdYkoulWt
	gF+cmwAXZ9cEKPWCH3m3Wmu8UfI3NtOrk9wA7G9QV/EML2RCUi2a6Lgkk6KoIe2VljOfqTIluqk
	tHEV/Bo7lqaxvUp4VPEyFLk0jj3S8lc2Ce7Q3weDwaPWDxQMZyYhuOu9FMiN6R6EfFp8Sey0XH6
	xbAUIpwH86TQj4XTw4dsDhlnjaEdFoJTg8gbUNzFg0cdnHUAKUdzGN2CujabzXk+EbdnJ8yhqcE
	rTNUaNa7NCzPxHM4jzcJrkp+Vmir5I4QkrjRa+fXnfBrZLEXcSf+TXEqY/LP/i4bh++UH6MTel2
	wN4AIbSWQDgamFAqJMI4hmk7sgJLl5CDC97wiI
X-Received: by 2002:a17:902:ce81:b0:2f0:3a37:c12b with SMTP id d9443c01a7336-2f4a92b714amr20862935ad.25.1797144626494;
        Sat, 12 Dec 2026 22:50:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f4b3b71a24sm944575ad.34.2026.12.12.22.50.26
        for <mfd@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 12 Dec 2026 22:50:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4ed72293aso31511557b3.2
        for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 22:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797144625; x=1797749425; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qQzOwoDZVaCF9X7Nz7NgR3Bn/Ls3zHtdVUldCpJvF3Y=;
        b=Cdu/HA3BbpUSRsmZ+j/3XbEIF0u8XFVH4/iz8UXLuGFQDj6GMrR1cEgTlgCSTYmHoz
         GOy1b933LmhID3RXQftAZrINs+eoDPSWTtKP3fWyMe9SFf63Fvv72SwT/rLydNSfVFf0
         mXx0XBBWBGgykLS9xT6AdMRe/AHqI8MnQwcUY=
X-Forwarded-Encrypted: i=1; AL+hErHGdJE4cRfQjFypGrgC5yK/4/OuD31bCInqAeUd2STCMMoQmWtXTtLiRWK5j1L8WDASBSA=@lists.linux.dev
X-Received: by 2002:a05:690c:698b:b0:8b7:84cb:c0c5 with SMTP id 00721157ae682-8b784cbcc66mr1586567b3.110.1797144625245;
        Sat, 12 Dec 2026 22:50:25 -0800 (PST)
X-Received: by 2002:a05:690c:698b:b0:8b7:84cb:c0c5 with SMTP id
 00721157ae682-8b784cbcc66mr1586487b3.110.1797144624942; Sat, 12 Dec 2026
 22:50:24 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212125311.1494299-1-wafgo01@gmail.com> <20261212125311.1494299-3-wafgo01@gmail.com>
In-Reply-To: <20261212125311.1494299-3-wafgo01@gmail.com>
From: William Zhang <william.zhang@broadcom.com>
Date: Sat, 12 Dec 2026 22:50:12 -0800
X-Gm-Features: Aa3M54rvctBgPPt9zA94NuAdp2GP8CTAOB3HtD8CFyEB8Y0ew49baVETZJuJUE0
Message-ID: <CAHi4H7GFw3UPk4EG=WtQJLHbFpSzBb_s-EJkn2QO=sopLKb9Ww@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Linus Walleij <linusw@kernel.org>, Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000003650a06627e57ce"

--00000000000003650a06627e57ce
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 4:53=E2=80=AFAM Wadim Mueller <wafgo01@gmail.com> w=
rote:
>
> Add the watchdog and the MDIO controller. The watchdog is a separate
> block at 0x480, like on the other BCMBCA SoCs. Reboot is done by the
> watchdog.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  arch/arm/boot/dts/broadcom/bcm47622.dtsi | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
>
> diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts=
/broadcom/bcm47622.dtsi
> index 485863f9c420..acaa19bc858d 100644
> --- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
> +++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
> @@ -102,6 +102,14 @@ psci {
>                 method =3D "smc";
>         };
>
> +       mdio: mdio@80411300 {
> +               compatible =3D "brcm,unimac-mdio";
> +               reg =3D <0x80411300 0x10>;
> +               #address-cells =3D <1>;
> +               #size-cells =3D <0>;
> +               status =3D "disabled";
> +       };
> +
>         axi@81000000 {
>                 compatible =3D "simple-bus";
>                 #address-cells =3D <1>;
> @@ -126,6 +134,11 @@ bus@ff800000 {
>                 #size-cells =3D <1>;
>                 ranges =3D <0 0xff800000 0x800000>;
>
> +               watchdog@480 {
> +                       compatible =3D "brcm,bcm6345-wdt";
> +                       reg =3D <0x480 0x10>;
> +               };
> +
>                 hsspi: spi@1000 {
>                         #address-cells =3D <1>;
>                         #size-cells =3D <0>;
> --
> 2.56.1
>
Reviewed-by: William Zhang <william.zhang@broadcom.com>

--00000000000003650a06627e57ce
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
YeuG57P/d5js3otqqWj3dpG4Xo0IaGtbFXMePX4+4pAwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEH
ATAcBgkqhkiG9w0BCQUxDxcNMjYxMjEzMDY1MDI1WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFl
AwQBKjALBglghkgBZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzAL
BglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEADjmUMTHq4eDQEWCD/La8LfNNg7sa3QFS18rF
HzABssGDD6ksust801LC2Tbi9VxRcrs7FQHG89aOxjA5F0VExhh+FEGlxTucNHlCKY0ZC3RF8c6v
SC73bMLLY5pWCd88jMybQV5slrg6boA1STPD97t7DHCFA60wrD6pBaU0UE1wsSoqg/q3yb7zN3ec
W0/6JQzy7yxkz74QJVAPfipenYpwepRRIJqwZ+vJazRfTwE/RJVvCFQW0okMrmNKvRp6qL+1MIO3
G3++UaUbjGChalKxkQucyVxvoZ7EQejO9NaH7CF/Ny5W4kqRYLjH9FF1q6loJw8Ub07LH3Ut7uhn
OQ==
--00000000000003650a06627e57ce--
