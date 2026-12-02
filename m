Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230236;
	b=4fJ6Hx92xdexidEbyChho7R2aleG6FgO2OWlXbNARUELU+C0bNmc5S9/mTCIaArI5n2T
	 8ELtVpxAMrTJ/EKQZvBaC7TCEc1hLhiqd0ryc6W/w0FImxBzSscp+nzIEOsud/ID/6lQa
	 XSkAOoyejs5hZsQH/XL5uxG8/Z6b3ibJhGhHPv4Z8Ie8W+VfZZZ2XUmZRQAcJVfEqA3/9
	 RoHhsmKTl4kC1hn9pARSZbqRribp8e97I+0LXGvNQL7uzOpBN/Fot29fRNx5JJPgA3xDA
	 QlF5GNH4/IeXEr/hL5yTt11n5fjQ1vi2tutAV5am8jg9gCNtos5H7djQqmzhj9uP2Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IcgG5v4KgAlFbSpSvK1XtFvFupH0WwBc3zAI7w/XWKQ=;
	b=b78ePFwO8POUxrrxbnrWezDrGM/03D9zLi/j58IxQBOscf0Memsk++YIG1RR7SyXobQx
	 X8RDqT7HUJx/vKcKTTeJWXdE1tGanQK6CS74D9QQURbF+jRtg6eVb+7PpY3j25vZTFEBt
	 nlntiEp7Cihr3rW7Uc9pivRsCYR1xdUFqRW8EGIcoSuy160Acm7SEouLKli7dIO8uhL1i
	 DtALysD8McnNA8BdJ24zcMXEozOiJdBilMT6eXr0aKQ1cuqkK6XnQJJtz6/hyQzFegawO
	 sXW7D2aNH0iKo5kemNVcAXASmLelVznXeX92RLbbYwrZrQC6HMoq+1us0vOr+gUi/iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHR2Y3JT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BB8606A322
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 16:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69BB8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHR2Y3JT
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-15ea896ddc8so21493695c88.0
        for <mfd@lists.linux.dev>; Wed, 02 Dec 2026 08:50:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230235; cv=none;
        d=google.com; s=arc-20260327;
        b=bOWithoBPjoNHAhnIHuvmTXPvbDxZPMtrWZ3aVqfQU3/7hgoMwSNr5QlqrdJhnGBQ5
         ru/7HwMCLTyNSSTQsAVN/1EglytxUdhFYyo8KlRuNBITSEvpYQw18ymzcvh5lcPZ+k+I
         EvFe4GBEiXU4npZkHa6ZZ7bk2/g6lej5IExELrSFtM0KhkK0Hxy9WvmxOfEZpwSV9uR2
         eSaWR//JvLoe2fuRkfsSvGv/JIaagpfj1kBuRvZIUd+sP+0qYUyMjumCV+D9TJQOoLKF
         8z5HKa3i2zcv9bRrHwUi6wIc/6g4+WK37jG89RJYQDYaxVFDiuVw77znaGzcEJ0tR7yL
         8mCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IcgG5v4KgAlFbSpSvK1XtFvFupH0WwBc3zAI7w/XWKQ=;
        fh=VPNaqgO5SrJtYvyQy87tkGj4fcTByuW8XQKmpQgUKiw=;
        b=UajaXTHXXPR5uYEDsTCQyNk1OCknkqUGoEjpoC7hpaDjuAe7bg+Hvb3+9Sj4rs+jqe
         xx44WKKZ3Pv7TlNP/bC7ikXSFwGyV+CczsZsmSDcIJ3tpmVylR+3AaWVRH0Eb2inwuml
         WxazvqQjUTj7AquD5iriBhGCvR00yhuzH0AyFf2xuRComXDbroTf6AFqbXZjMxcNc+X9
         gulS3M+NFv0xe0FnvJ9+Ha1hBAjTyB6DLBV1AU+X2sIAqiKS4m7vOsPYGGYe9sXV297F
         MFa2K4p0VhLyWUXZb/vj5WTYETSKcfPVwmVIrZPnXdFeEzxAzv8wGAarVsS+IyuVq4Z8
         GGqw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796230235; x=1796835035; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IcgG5v4KgAlFbSpSvK1XtFvFupH0WwBc3zAI7w/XWKQ=;
        b=zHR2Y3JTE/IQg8rgId+XJj02DjD11WMg2TJoYvH4FhiGkiZjLoSqLhlAc7rQRWtwVR
         LbljvKRCCowkgIF0CN6HuDQ57p+kqI/XacGPI6c5It2A+RjlfnC4sHm5DV2OgUl2AGsV
         hp62qcmsmkyYJ1Cdt98wC8A6aTLb4GfOkwPZrXbygzl5yrAXwWzcDsOMOrpUfqu0kcLY
         Pr+AXVitsNGPvgJHZtrMxzOm5+Vk9D68Rj6ouhBDlor72zseN9M6/iUv2O7EEg5KqS4c
         KpWgWiJZ/RmU0k/rWu+6eci7winUgzWL888x8pv/17VR7AOFrWGqEBUklgHL5SjHR9oF
         yksA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230235; x=1796835035;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IcgG5v4KgAlFbSpSvK1XtFvFupH0WwBc3zAI7w/XWKQ=;
        b=oRAVTGfg4zCot4dWuX0tTyF2faUF0zKOM72phuUNIbxpyoJvOLs/jB+j5QWDF6gOwY
         t956nPR20zuoOheEYIMKvLOvA9ZYTOUwT449Ck0YGE+UhjrtdBNo7xmXNpDYlNZ11KHj
         t5UUp8L1bj+FmUZNTpgr+E33SuacIjYsBTdFGkA8ZcETN9XuXy/yXPMKYLmu55WD3uMq
         A7jwfoWM1j8myzdM8BDGwY14K/9rb9GuqeW6HQYBh2RwT8eSKr87rIryyXp14mrY4CiK
         5T2ya8Q1EUsMYvEw413ujn3LXToGsK4U6qSvqBO/OSo7+P2+L0mLGbV2+NoAQo+6HRui
         wjNA==
X-Forwarded-Encrypted: i=1; AL+hErGgNmrScE0Erb3tr4p4Ezkh0dNAt7ghux/ZlGWyc4j8rS/eMbQvOSjTMeafEsjMobGu3S0=@lists.linux.dev
X-Gm-Message-State: APuU4Z/2ssQSq9oV/NMFSgJJKdJcMaHz92INA+lkP2E70gpqmGytX0yy
	NvfTswVPEmYGfeVPxOcXc9dRWz2jC7QIAZ6Wtj1ZPYQnlaJoKPxV0kpFdQj2TRHfwm16YumwCKr
	AyfUSrRlwO2jocvI9IQp0+f26PB3rO/o1mw==
X-Gm-Gg: AZFdTZf44x0maSlIbrVo07EZtWqxfK8J3XtZmczu9f7+Yt34ru1IdawqhiQQjsxIQJD
	PcgYlv1/irAq8KhYvWWD5DEjXu7Y+9KeDmA4oiakslJ8My7prgMhenCmRsAdaYG5P1V+V7dxks4
	oRq7n5PFtld1WGOmoLsuUHFy/Fy5qczkQxl+cEdJ8XilkBbZFp5rav4mXRRawQ4ITMS5lRdoxOm
	+XobpGUB5thc13I1phhgaNNXpI44B2JOEih3kplOJVwtpUOvpN9dhKG34hDqDL32BzA6w8sQUaK
	S3kToxN8/yxvmRMXjxNxaXbqwSQXmuImEpVifzBxXFxhLbGw8Ms53o1WmMOw1pa2UgM++ExcLvc
	1uE7yxhHfGBe0uAW+YLD+MUwYFoR0nwa4iSevt5S6xPELboonOet9EZjIch91PCX3gAR1l2MHHj
	hA6OGht7s53ItYj6lWUxBKERU92vZjK4V8mK1wUBHPLblk2e3zCgM=
X-Received: by 2002:a05:7301:6408:b0:383:1bfc:f1c0 with SMTP id
 5a478bee46e88-38570f27a56mr38022341eec.32.1796230235411; Wed, 02 Dec 2026
 08:50:35 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261115090520.102216-1-clamor95@gmail.com> <20261115090520.102216-2-clamor95@gmail.com>
 <0670d537-0f9a-43dd-9d48-90272f04f1e2@sirena.org.uk> <20261126122936.GH38590@joneslee-macbookpro.roam.internal>
 <c0bc9e91-fe8d-4c0c-a6c0-f7c8d4d086a9@sirena.org.uk> <CAPVz0n3tpcEteSfU+51_FeJaYYMwz522h968nWHSw2gz6+336g@mail.gmail.com>
 <20261202161150.GH43081@kernel.org>
In-Reply-To: <20261202161150.GH43081@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 18:50:24 +0200
X-Gm-Features: Aa3M54rWs7Cg8xQ9D6ZbkhsJfQDDY5emvCueqMX5YKSSjkoeq3-0E5nbN5mTltU
Message-ID: <CAPVz0n3k=N4aZGQdQXU+Y=WYAJ4Gu4-saLVQ2EF72TCWN2eJmw@mail.gmail.com>
Subject: Re: [PATCH v6 1/3] regulator: dt-bindings: maxim,max8907: Document
 LED support
To: Lee Jones <lee@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-leds@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:11=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Thu, 26 Nov 2026, Svyatoslav Ryhel wrote:
>
> > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
15:24 Mark Brown <broonie@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > On Thu, Nov 26, 2026 at 12:29:36PM +0000, Lee Jones wrote:
> > > > On Sun, 15 Nov 2026, Mark Brown wrote:
> > > >
> > > > > On Sun, Nov 15, 2026 at 11:05:18AM +0200, Svyatoslav Ryhel wrote:
> > > > > > The Maxim MAX8907 PMIC supports a single LED; document it.
> > > > >
> > > > > Acked-by: Mark Brown <broonie@kernel.org>
> > > >
> > > > You should just apply this, I think.
> > >
> > > Well, it doesn't apply so...  :/
> >
> > Obviously, Lee did not pick up
> > https://lore.kernel.org/lkml/20261123150224.199601-1-clamor95@gmail.com=
/
>
> No, it's still in my review queue.
>
> Why are you sending patches based on other sets which haven't been merged=
 yet?
>

Because I don't have all the time of the Universe to wait till you
check and return previous patchset. I am not hurrying you nor asking
to accelerate, but mainlining of asus-ec for example took 10 month.

I have clearly state that this series depends on
https://lore.kernel.org/lkml/20261123150224.199601-1-clamor95@gmail.com/
in the series description.

All patches in this series and in ADC series for max8907 are built in
a way that ADC and LEDs drivers can be applied independently, others
should go via mfd. But you asked to apply schema separately hence all
this discussion popped up.

> Let's put this one on hold then.
>
> --
> Lee Jones
