Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796460418;
	b=llBOWIaqzTJPQfWxd8pLcSCiabkip4nVO4EcWCdPOJaf++yfDdL+6zpF2U1CaSqDnWae
	 DLPYZaDlsDMERxOHWx3sGJ94NZwYtLsWoFMho19pCIfX5282LwGtuDz2wweXV+CVRHdcG
	 2/d72qSkiiGTA1v6DJwbm1Pev+VB37GyUMt0mcLZL15Ea4Cux1aaa7wy7KevL4CmlF1mT
	 J10TPfXMYvKafvrE1SYR8NId6uApi8CZtgEnaO51LO9lkppJblliTeqeAqq71YavN5nW7
	 2U/8sN5B937oXK6zYNRSRMqLRWPmuij5juP1MuQC3Pbl7GggFM6dV122EfXtt3HB3QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iH6YIDDnzApt8w4uVlrwzkAlPJJiFIFoiehM4jJUX5o=;
	b=HKJ1WZLSvF3FOjLvKIy/rGi39WnRJYK1pWhx/EMEYYNerXLQw2vqjj1DZ9iZpBfDZIMu
	 6tqdAfyny4/h7gLnjZM/nb3jE9rvVkuuJNTrQCI5JzHP+G1b+WYL3rl7JX4wl41QTn2Rm
	 wklTT3kPd7zUn7fAuP2e1cgj7hKM8i8G2VOVzWwZ5TZyWu+BXnMz6USOD1nMPDBXGWlBE
	 a8ETJllNnb/1zz1l5EFU3W3Ucf5wtQe+WpkpYSecUJizuutTg4mx5XzO/arN3BB04xAQB
	 7ktl9F3tQ8ZbIepOgkqb05LVkbioGtOKmsb5qor40DNXTQ1CFNBgCgKm7nGesO1X0yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cU2zg1o7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E91606A330
	for <mfd@lists.linux.dev>; Sat,  5 Dec 2026 08:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E91606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cU2zg1o7
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c71feeeaso2208175eec.0
        for <mfd@lists.linux.dev>; Sat, 05 Dec 2026 00:46:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796460417; cv=none;
        d=google.com; s=arc-20260327;
        b=FPn5tYlJKJMfg+QmBYKVITCaVOexplbTnuTy53Pz9vN8CvjyKNCevYfWAh7i8Pa5Co
         PR8Q1HeuK+hCZpKwjwfFnMb3MRwi1PCUcXt+ECTNrm+SVOXAb6IB12ngKG/erHhIgs42
         ES2wrKfZFR64uDjd8WroHDMBm4XHGaSpPSEOP3MEnBtDCEIYD2d1NZqiex/cuHW95O78
         pED8sBZAzF/mJd/djuVb8mVIJoLB/3I4C1QqvnVGLndOIDzz48QiGVVa19TQ1fQjMWuX
         AiUJtWsFHN7W4f2kmHBzsJU1R94qTk+ITy1sc4NVdxaRlWdENWxIs7dJnrTwYFgpUUJF
         qTrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iH6YIDDnzApt8w4uVlrwzkAlPJJiFIFoiehM4jJUX5o=;
        fh=MPEEwaGhvtU8PjXo9AifKoRx3CHAvSia3YMjxnXIzVM=;
        b=NeHou4vrDSiuLUNYLeaXm3ABQBk8SjLnE0t+O3yYqaAF9FfnC2k6tednhb3FPowWoP
         tTYquuxW/MAl7NOLhOmuY+VKD/jAl8sjTtKMkSwHxe0cTA1Q6zP4yPoKsbfQnhgNL+qm
         20COie4x+p6SjiAToCRClzXv+1cnyn4Tk8hMoYMPtA9x9NUUuME+A6Q3rK4HcPWKoHGu
         70g/0IcrHBZuISoTKdhBPBKAwYM2kYoyxH2d1QHZ6KBs3OsI9mbonvJretAZ5FvSNBe2
         5Sa6eqevQls52jXPPfDj77i3BpxK2yg40hgtUtDWdDMtgE1A4eHxI3J3i8M4OraRk3IA
         ozpQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460417; x=1797065217; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iH6YIDDnzApt8w4uVlrwzkAlPJJiFIFoiehM4jJUX5o=;
        b=cU2zg1o7P4Spi1cqsMN1wbCpdTzMBRdNYir3JiecJ8GomU8hBUx4h0+Hc9goWr3Wol
         4/MjsQrUklVaQe3ErlT9eprVmos8YvvkuGPCdaQbLka8aCTtLcXbwOuZAhNK13bfOsYx
         6nzl0PaluNheC9WOtJgjhWsihAbyKm2/yXAwHUagO9x9GfY7UkvoqJE4wAXttigcR6gd
         p2sCses87oiPMCshFLFnHilbLCmYTagQMMn/nHyYcXTJcF+eGhVKJFGK5vzRqYzSMnbZ
         w9sD8sJnVqg7Fm9H5C1AIdJf8OEZePTD+9f2ZFrKTHVdrsmXgOOJIXUiA4nTa/ziS+6U
         +wpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460417; x=1797065217;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iH6YIDDnzApt8w4uVlrwzkAlPJJiFIFoiehM4jJUX5o=;
        b=UClJhp9ayDsC1mACGGeswXcsZ1Eq4fZhEWX+LLpnsHY85prJhZN3vO/9Ga5HjBAWgt
         osAywmGLQU/X1FRIlxYb1sAljdcLAoN0YwHBU3otkuyRw4+EAdXOpYyqY1SwOHSivOuN
         Hec+JW2a7B+RWNmUJYaQ0hLKjMwEjtypTFIVo8OjTtHamzQShYSiOIxrlSFBhiNgeaL3
         Ls++CvR0a5Ld4KT4ZfsoCRlhsXt7bJY2RPq3jDlezWF9jRlgXdXplrAJI2aovL9hFR/b
         ZxLuvDYX9N7je0EUWlX7+6LJ7AHC6Kuof48WdjH8DF0ljMojL188PcJwCfGFZMsBDmBQ
         TwBA==
X-Forwarded-Encrypted: i=1; AL+hErF1x839Ne6AR4gMuQGSFb+P+4tbxhQ0BTtwIPvqWa3A2mDAg8tngOISlpYjVhMMwNG5Pjc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGQzBs/UvQHQoSWOYH4ElxrQ3yd+JDUAwBU/juvVBPG9ML6MUu/
	qcMiqZQDGQMIPv3u8eoRAB3PfBqMXIBce7TbHO5eJGCZ5ZimmkXyKCdYOuImlzKkgghIqVWdWzc
	H59bF2HxJWVS/ek5VqrDEsyJjsFsOel4=
X-Gm-Gg: AZFdTZeTnxVuoF/UQkS8maXkYw7kcok+l6tRHIV7Vr1rjlaSoUl+yfGBWLPRJL96kjg
	GomPNmq2qjrbBg6DmYdJ5cEk4bRl8QXpZHBQ0MnytezxMPV0XNPlKcqWCBSgpyW9BZfZgaHHVpd
	McchVgVj3pqoNAZWvMQjcY0ogPhto/CGgl+x8yDA0G/aVYNiQERCAKRnU9w7QU/LDrh+yBQZAb9
	DW6QjtjMk502VkySFuAfUC/1kx3QqAJbMunAxVVLKEpGq6VxgLm7fO48Z5e5wn4DPfF8xxGGQb1
	lMbM6tZTtMeLSytoBPMIj+Er3oz/qw6D3J3/RsanXpImlZZt/zevNZP/YgreteJObMlKl8ErxFA
	uQrKnOcSkYgZyc/OLYSCNiFhswhdxYXRDURgZuHtEz/XUzQNd8e5HeSHSk8mvcNfcSOHyQD7H8Z
	3mj1DzmNqVKcE8Zvu3mj+HvVmQa7W0bNeAisYVUJ9/lMDawwhg3oU=
X-Received: by 2002:a05:693c:831a:b0:383:b90a:3535 with SMTP id
 5a478bee46e88-387521b3227mr4437025eec.24.1796460417211; Sat, 05 Dec 2026
 00:46:57 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204060605.20688-1-clamor95@gmail.com> <20261204060605.20688-4-clamor95@gmail.com>
 <sashiko-outbox-249210@kernel.org>
In-Reply-To: <sashiko-outbox-249210@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sat, 5 Dec 2026 10:46:45 +0200
X-Gm-Features: Aa3M54pvENreVrBrLdkaycmcU5BJIPRyPRb8HVSM8shBuZ4ITC6qaSkgErojhfw
Message-ID: <CAPVz0n38607froq2HMBi_A8zzbyeviU4dbAp8eKy7szX_Fhahg@mail.gmail.com>
Subject: Re: [PATCH v8 3/4] mfd: aat2870: Convert to use OF bindings
To: lee@kernel.org
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 4 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 08:26=
 <sashiko-bot@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mfd: aat2870: unchecked NULL of_node in aat2870_i2c_probe()
> - [Low] mfd: aat2870: unused MFD_CORE select and missing OF Kconfig
>   dependency
> --
>
> commit 8eae6697bf7acb1c55037a0723f2cae6756c9ef2
> Author: Svyatoslav Ryhel <clamor95@gmail.com>
>
> mfd: aat2870: Convert to use OF bindings
>
> This commit converts the AAT2870 MFD core, regulator, and backlight drive=
rs
> to use Device Tree bindings and gpiod helpers, removing platform data
> support and the MFD cell registration table.
>
> > diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> > index c7ff8997beb15..889155282b82f 100644
> > --- a/drivers/mfd/Kconfig
> > +++ b/drivers/mfd/Kconfig
> > @@ -130,7 +130,6 @@ config MFD_AAT2870_CORE
> >       select MFD_CORE
> >       depends on I2C=3Dy
> >       depends on GPIOLIB || COMPILE_TEST
> > -     depends on GPIOLIB_LEGACY
> >       help
> >         If you say yes here you get support for the AAT2870.
> >         This driver provides common support for accessing the device,
>
> [Severity: Low]
> Should MFD_AAT2870_CORE drop select MFD_CORE and add a dependency on OF
> (or OF || COMPILE_TEST)?
>
> The driver no longer uses the MFD core API after switching to
> devm_of_platform_populate().  Without CONFIG_OF_ADDRESS,
> devm_of_platform_populate() compiles to a stub that unconditionally
> returns -ENODEV, causing aat2870_i2c_probe() to always fail.
>
> > diff --git a/drivers/mfd/aat2870-core.c b/drivers/mfd/aat2870-core.c
> > index 5d43fd1da96e9..f5409dd91efb3 100644
> > --- a/drivers/mfd/aat2870-core.c
> > +++ b/drivers/mfd/aat2870-core.c
>
> [ ... ]
>
> > @@ -347,60 +307,27 @@ static int aat2870_i2c_probe(struct i2c_client *c=
lient)
>
> [ ... ]
>
> > +     ret =3D devm_of_platform_populate(&client->dev);
> > +     if (ret) {
> > +             gpiod_set_value_cansleep(aat2870->en_pin, 0);
> > +             return dev_err_probe(&client->dev, ret, "Failed to popula=
te cells\n");
> >       }
>
> [Severity: Medium]
> Can this populate the root Device Tree node and leak child devices if
> client->dev.of_node is NULL?
>
> Because aat2870_i2c_driver retains .id_table, an I2C client can still bin=
d
> without a Device Tree node (for example via sysfs new_device).  When root
> is NULL, of_platform_populate() falls back to of_find_node_by_path("/")
> and populates top-level DT nodes under &client->dev.
>
> On unbind, of_platform_depopulate() skips cleanup when parent->of_node is
> NULL, leaking any devices populated during probe.  Dropping .id_table or
> returning an error when client->dev.of_node is NULL would prevent this.
>

Should I drop .id_table? Since this driver was set for removal due to
lack of in-kernel users I see no benefit in keeping .id_table. The new
device using this driver (LG Optimus 2X P990) I am going to upstream
relies on device tree.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204060605.20=
688-1-clamor95@gmail.com?part=3D3
