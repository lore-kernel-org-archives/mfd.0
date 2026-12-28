Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459318;
	b=ZvyXyjxV78G7fWxANopvyoYwAHg8axPWU29xLE6J2B+rNhy9YGzDv2YIY5bR8gt2Qjh+
	 ZCXMQSnSVRUSEGHHYIVyBbhEO5xQ0sVOhuyriC1S+Dib89afVdIYamHMVt9hdlVpUtM+4
	 vOxKlS2du7q4sBtHrnkz1Ns4+7hEiUtwePCpKG6Z0xWG4xTrOnztJbhRKnfTUpYiQ3MFR
	 3VE0OSFUISk7z/pOqkZFGlwvszJAbDxv4rz6cmCWI0Eqlbh0Dsk7ZKQAufljpCiXodu8m
	 zryqHPFRpReernuOs5sDSda9Q+ugDfnuOVHOAUIthss1h53j7n3hI3id9bFP8r/FYmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
	b=rTWPgtaWc/lvB3DiwEwITlyTH9UXqAvWP6Q9gyLIawQbIow//G89ddZJskhNzQ0vwoHo
	 X7EC2skiA4qYqAI5it1e544sWUjwH4YXBxY+6Rs9zuHIPuy0gkIKeu2Wu25HvCUB8JZiX
	 nJapXp0qBb7qigrN2eUdt0hnkXq/uep2iNIGLtpOak1VRB/WmOMdReYXfhXMnfHUd3Xmn
	 5gflzbRWKIJCCVH0eMwjcBeg5tF66kO/kLPbqJlC6m6Ey1nptu6K7ajI7QrY3sBt8H3hY
	 mPOFs7amG+nKCMAqYUb7eDTJWsIHVA46xFJHXn7FAuWyqoUL0lxPyI0TKcTj462zRUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDS437ud;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D01606A687
	for <mfd@lists.linux.dev>; Mon, 28 Dec 2026 12:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D01606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDS437ud
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-68253fd60b0so853145d50.2
        for <mfd@lists.linux.dev>; Mon, 28 Dec 2026 04:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459317; cv=none;
        d=google.com; s=arc-20260327;
        b=Zyw+1rbQd8M6ljjBqykyELQwQ09srw48r/2azpMkKvaDteNDBcch33sPgakuSwWLHo
         9k4ynTggivq5I336qiPYbcCf8Hd5ar7TZTakQU2EM3E9S0Yrc8i2zdGglArDom7sqI+3
         hvmLpTD3z0v5/4nOR4zfc+FOf0u0v5+xlun/Aivbwl2p9z9rMyToEWjDEVKu0uLdTlzu
         FqRLILngInlPotPgLBv9AKQgCR8OaysFbO5tFb5RhTISI67++SnhqVeJb2FAHsjB3qac
         JeyxcVIibYxecuIoMl97+o+ByqRdDYPdLQ95UGMYI9JFBGxLsD5D4ITRyMJM/RFba/Ti
         9T0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        fh=9Zl5IltDNpAlpSVXF3WfD4soY3kBKdsYPbvmzynUzqQ=;
        b=pYSobApFr0wpWXqzC2yrA+gCfYW9ejQdwHSJtG0tGOYtmbX2xFf+eGIauiKM1AoEsZ
         uUX+n8EDc0R/YQ4yVckrZhEL6HBdYu37KvODqBWA9q+jHGJuOWrzFiE2yKhJ0IqtFDrA
         FwAjYderBP8hejrFjLmnvdOa6ZkkAtstOjpI4t7UmFpReztRmub8+BzPa9ewd4nwf6MJ
         Ygk+qO0trfnwRYPibEQjv1NjKniQUHdky++cQrsqGGsxLZc6fgnZzRF1ayAb8xQraiWT
         PXwgaubO6S6nlpxN4sh/tRIpfaAM/Oo4oF0wcQ6mBVWr5G7hQyX4iEvBzouAFGZrY0lL
         ntIw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459317; x=1799064117; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=XDS437udvYsc5+1l/lSGhk0ww918AlRLecTAhA049etwiaOKI99SxmevyjrVhs0EMf
         05TpgeH2mkLA4DZkib07YfAFQWUz/RCJvaCOu7FDHHJFAlY/O18AsvOfBV2xPgodOtj3
         dwa+1+Q9JlnHGYBGVyOFagurB3aRI469FWyIplw1XcEnXo+9fT7H1WI+FcxBPzP6ZVJg
         rbc427gqhmClL4aFjF9aG35vfshw7UoTD+7I9VQnS/WlbWsj3C8he5hO9D3ENyhBblul
         aqXr0lhVZZv1clVIGOb/81UWCzITE84TvNd8rhqt60O6H/aYGUBHLtlIlMtqz8HqMhgr
         kTAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459317; x=1799064117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=0OjUjnmK5ok0AiKSTIONN+2jSzBTvBES4ByI6xZog0FIYqMHIpgU0k/Homnovf4a4E
         fndUiAqY2HoZ+y9GkVDbAPmeOPElEye5eLg4qDZGMar4iqAmNNTZwEmip+k4OR82fkKv
         8GaoDqg/VDqStIxxQ8GyotXr2QcJtQZHbUYKcb0obxWFkS+s/il3yu1GeveGKCJkzlyC
         Sz9M3zOmvxLo5RxDkKtUv+iRRkMSZHlrCi+Wx0l2d7xuio3uOPTG+kr4YJ9h/YnzYZm6
         2U10c49fpIIm3GD8BqsWdDJnQE9SIU2KUYUxAajujqowZ/4WVCJxZ+CBi3mQKsFPcond
         +ryw==
X-Forwarded-Encrypted: i=1; AL+hErFFWgcA6hWF0/2vYBsygVE2LA1MQPxZmPcs71R8eh9HCrnor774JDvgOuhKWhfX0vQkPLI=@lists.linux.dev
X-Gm-Message-State: AB4q+uH5adcPOi6wnyr0tHvRccsdMWg+OB1uni9mKCZ+B8D4iTVTr83Z
	Isluj8fj4CpH1/qhvTCtP5qXkv0eUklzjA1uIQ2rnkKwzrO8bqZu4rc+RlEOUlSmwbdJUQdmU90
	Yo9HKegj+6BYZWtajkEWyZZnfqSBB1SA=
X-Gm-Gg: AZFdTZcnZDfcsXVYyS1lMt98zdI5zGF1Ng+mjc7pVvnXWEKF3uCJ3ZAnmCyXyrbYmzz
	fc4mjBtxXnS9G7FMGrF3TGQtDwjO9E2tynorBgN8xs2fi3GdO5aSO4LpYJyHJ8siSQ+Ni0DtFNh
	v7FoMH1U/tyLKvf0GuaUegDt0leijyW+lTK4A4fzqIOToNYrqaH0haTdQilcFChRU1EXytN5qoT
	ArAlda/eFiG2bltk1SS/2hMBukJ8pVZYrR85LX3vuJhZhYRC9F31isqPQDD7E2r4zEnQ9Lv9txH
	ieQ+00a5Kom9z0EQYv3Mc+GYDGn6ZZvIEGWKxEP2GkVFB13Rb5NXlqIYnQu9X7lPSzTUePGvFAi
	470d+OWIIqQfRkG+eGTmdnalTDe2KEHiNrMKzUmDOFkQ24j+4FGi1A4r2pSBJKSnlOHi7a2lb4b
	VuVXgbKiJREorIWNOEjp6/9PxwuxkPm27+jTXOrsP0EYf7rXxD7Xr0O6WdLtFeb+tTpRr30cMny
	dxcPNR+cB7FrPNXCmDBvHhbt5/pQgTpzmpIJEK1v4vxPHU++xjkbVBircV+OjCNtbv5yYpJ4f/D
	QC6GMenCyHoyfXHdaA==
X-Received: by 2002:a05:690e:1919:b0:682:f1b:680c with SMTP id
 956f58d0204a3-6820f1b6a9amr5744454d50.35.1798459316680; Mon, 28 Dec 2026
 04:01:56 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com> <20261228112652.21317503@jic23-hlaptop>
In-Reply-To: <20261228112652.21317503@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:01:19 +0200
X-Gm-Features: Aa3M54rTrtVoq80pDXNL2DO73ViIgIvMGAanHyNvumClvFGdJ10a1ugBJRtrh8M
Message-ID: <CAHp75Vf5zCyiwsRDi4kr7WBqCK2amL0Gi68bMqP2tHnE7598GQ@mail.gmail.com>
Subject: Re: [PATCH RFC 04/48] driver core: platform: Prefer IRQ resources if
 the OF node is reused
To: Jonathan Cameron <jic23@kernel.org>
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>, 
	dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Nam Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:27=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
> On Sun, 27 Dec 2026 05:55:08 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:

...

> >       struct fwnode_handle *fwnode =3D dev_fwnode(&dev->dev);
> >       struct resource *r;
> >
> > -     if (is_of_node(fwnode)) {
> > +     if (is_of_node(fwnode) &&
> > +         !(dev_of_node_reused(&dev->dev) &&


> > +           platform_get_resource(dev, IORESOURCE_IRQ, num))) {

This might issue a warning message if there is no i

> >               ret =3D of_irq_get(to_of_node(fwnode), num);

This looks like fwnode_irq_get().

> >               if (ret > 0 || ret =3D=3D -EPROBE_DEFER)
> >                       goto out;

I believe if you invert the conditional order, you may make this less
cumbersome.

--=20
With Best Regards,
Andy Shevchenko
