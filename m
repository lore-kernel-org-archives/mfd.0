Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798103599;
	b=W/G4ziuR+VIH/Po/aiK7USbu5MFOLQhsdSUtvGI48dF13p9kk9NMESHOVOvRTIv4JR6g
	 WT8ScXyG4fq1dOK5owWNLTLX9xibw5Rns9rMMLd1hBx9y0dpX4wgByZPndvDzFqRFcG2r
	 QSFh44YGAaXavdHZkH+zVH7Q0gqZT9dEychkL0+Zn0p0wlzY882ZPFj1QGzrBtzwBtxqz
	 na6uRpzt9KOK6Fm5UWyr0E9L2a3yKVsdOtVk2AHjCOEQPy4JShwjeDZFLeFQ6ecRVUeiJ
	 MdZH2GykjD8Ht2uofA6DONaer8EuKQS9SmX9q/1mfBDbJ/Sfhew2Rf3VBES+5mDRAMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=M/b23TwAcDRhXSmgV3gic6saB7B5Da76KuziD8gtFJI=;
	b=Jal1c1VC/JCzRv/FGSy9L3BFMFudnTUX/70Mn7K6NdLbk9Av7VpsvKMugVykwWiOPpdp
	 414X0x6HUXi2gnCP92G7dfY4/aBJrMqcrQCsoIFbgCFVpE02I/O9PrPKcRTmG82J81FFX
	 QMLmlwaWm0s3XNsUCo1+gwfrXG4cALsAp7K4WOObFkeQe4wbxoatA29Vbn+4B3osTizC0
	 qt5eEviEFkFdf2FIwyR9JairB3JfRkVT3uYr5hQznnevM43Bc2AX/A+6djLGGUWAFFsmr
	 HMvFgZmIttwoYlO8RsgchEITzytYloPaWiQvsuIfdVx0UKE3QIU/uR/ztFCTR+JLXFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZMRgJ4m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A939606A31F
	for <mfd@lists.linux.dev>; Thu, 24 Dec 2026 09:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A939606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZMRgJ4m
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5608e3fb9f5so31200241cf.1
        for <mfd@lists.linux.dev>; Thu, 24 Dec 2026 01:13:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798103598; cv=none;
        d=google.com; s=arc-20260327;
        b=Kww9QRtluN4xO3h9Hx4NjKtXePD5dbH/FcdWUdYo+aius6M851Ml0LMsPHfnitkJBg
         X93RBxX5NBUhzXVVC1udClpCs2in5V70BhoXMgYQplr0pnFZ1Xzs8BkYwTMLcYM8uS7+
         M4Kj5E1W1ImhB2kaMpG7VNR/J+87bgMH4futt3X8cWvsNOZdWh3+fdL3FariT3QQzRPi
         1908KC8lBZpfd6u0rp3CoAbLCiqOBtu02OnHwDeVxuINw7FnB2KsdN4aRepd7qZBm3px
         0umx00mORZLHAeWNdzwDkod6KPy5G+v9G1nGnh4DRXlGbqchtguNSbcbBo5RVi6Hzq9j
         U56w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=M/b23TwAcDRhXSmgV3gic6saB7B5Da76KuziD8gtFJI=;
        fh=SKlRGCwKdtdyEF8Kb5l+vwcMyvzCcNyahRdpojZj6w8=;
        b=OVYHdtxonf14WKJKNR6Q8BCPXfjWZxRwqHpVk2yB3H+NYCZqqBSnmh/9WMZia9/0p7
         309qzjdSVG/Sg/g8RH50aClldfvcpeZWYtRQhOh3lboLSboFsI4cREpokDYOO8TRIivJ
         i+YWY8yeL5jI++r3yO2D1NfszDaxJ4DLUqx6qkkbPYGGi7LahkowM3iRLlASiOCX3q+Y
         1BPB3yrU8ZVqhBtZFmMz5zeoyuezohYY467sQ40agS6pOj9SNV262uSdjxPs9nBtGEp7
         vF5ghDzDSwOPJ/LphM3j6hLjRxfmPmi2DigVE9itjk6+bqPnC4Oun6lYUgksoze6ouaU
         qIJQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798103598; x=1798708398; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M/b23TwAcDRhXSmgV3gic6saB7B5Da76KuziD8gtFJI=;
        b=LZMRgJ4mwUlBa8dglFtU8Wiy1zNtVbALLoX2iPN69QiLyWo9voGcOnkfr7ExZ+UYJ+
         9Ua5uvAKfrCgFyNvRJSRownUoIgwrd5iNvQLAoggWJ1CHnYLxlU7Yfpt7fX/khSO8yco
         XQVhXm+1isHv8cDwVcpLewtO+5FLdu9cRHLK+8Rv+blE0YpzpTmikVgmOfOqwzW57VoV
         hG2x8u8xHR6YTJ8GnqI53j1IqlmiQ346hp8us/jy7QsT9+4T8s/sqb7+N5jgFdOkzk6B
         /jc1l6FoeOdCaIibs7/fGKCoc542mU+pc32lHbf6fVN0l+93cllsY9ybDsl+smqvV++N
         wrRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103598; x=1798708398;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/b23TwAcDRhXSmgV3gic6saB7B5Da76KuziD8gtFJI=;
        b=Ny/3Vx4OvTkM5WOkY4k3Atf1ZRKzfUuiNgMbiQhNeR//p0hSszht6MbfdDG8mEg5AS
         GtRf5Ct1y/Cbl8SXxPfTejsX6Iit+i+w7s6Kh+h8ipK5wKu//9DRC6CqHuvrk/IzZF76
         ktjnKsh7H6eHLN+pyz+SZ3o2yzntmrz0WP4ASePeFGhDD6inctdXK8unBXmFp1UrFe69
         s9wcZx0wWwkcz99f9QSzINIB4ScVy5dfngwQWrAAoNz0p3HQh9uHLUUb7khhQNknqSD3
         NsXGmXpOwUZQdwMq2W3kWlKjpECc+2tEaSNd07Kn1P5LuAdQUJDOUZ5Be5XdJV/WizlS
         CTIw==
X-Gm-Message-State: AB4q+uGwkKk0Fpw9ffNdWOCFxtk+bW8E3A2O3H7Tgou3E7G4VbyO77j0
	zUX/aPA0RSj3trFH5B9I69N1XsIknsWHD74fVgmojYm8BM+A+QzTm4PHyO/BCQzJp/dJyn5JrT8
	G+dNqX9UpicFPh4Gl1xLP5wFuYq8nWNJ7vR+F
X-Gm-Gg: AZFdTZe+fimswX+v3OLlFzKYehopDqExEMYt+OCqO5sxi2oJ2r9GXeryYOn084C3+kC
	MjFjfc4gWUbVWEERlSxn6f8gEerKQt2JqBDs2G8H0Fxn3nyioFKYJ85iyS9LWuwuz49G/cMFE3z
	TtV+JaHYeZhluIt81Qk5B3NRCdATfXbeK3RWLp/kglQhfvBDIDcO+hO9BQZhfaTaOu2iQhpmmsi
	yKjY/x9Ef0NoWMQlu4WTpzAuIGjZDcTVhelPE/G1FpwyP5E1ZOb7AnyWKihCE9fwxBK9AfGpe6I
	rI7+mtuqgTOiPPxv5QTG1fZYwC6F+3KxhhKXJcU/3RYb1UowwMTUUPLgM73/mTD7sfEhCqpyhSz
	lNFQmlEVTx6h7lyE8oTVdVyK1F4a6Mz+4csW0Z7/ObwXAw66qTRFv7gNj2GY=
X-Received: by 2002:a05:6214:5284:b0:924:91d8:be61 with SMTP id
 6a1803df08f44-9249fc380fdmr156805846d6.6.1798103597961; Thu, 24 Dec 2026
 01:13:17 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210091813.2572606-1-a0282524688@gmail.com>
 <20261210091813.2572606-2-a0282524688@gmail.com> <sashiko-outbox-260690@kernel.org>
In-Reply-To: <sashiko-outbox-260690@kernel.org>
From: Ming Yu <a0282524688@gmail.com>
Date: Thu, 24 Dec 2026 17:13:06 +0800
X-Gm-Features: Aa3M54o69YFUZnT17mEBnOeLxWnxwJXGuhei45wKmpBMJcnWlloRcGY_O6bhUqY
Message-ID: <CAOoeyxX77jPWvT=mqKbypVCBAsUSoCVC4LBjMuG_OMVC3V4qPQ@mail.gmail.com>
Subject: Re: [PATCH v11 01/13] mfd: nct6694: Validate the USB endpoints
To: sashiko-reviews@lists.linux.dev
Cc: mfd@lists.linux.dev, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E6=96=BC 2026=E5=B9=B412=E6=9C=8810=E6=97=A5=E9=
=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=885:37=E5=AF=AB=E9=81=93=EF=BC=9A
>
...
>
> > @@ -318,17 +330,10 @@ static int nct6694_usb_probe(struct usb_interface=
 *iface,
> >       if (ret)
> >               goto err_ida;
> >
> > -     interface =3D iface->cur_altsetting;
> > -
> > -     int_endpoint =3D &interface->endpoint[0].desc;
> > -     if (!usb_endpoint_is_int_in(int_endpoint)) {
> > -             ret =3D -ENODEV;
> > -             goto err_ida;
> > -     }
> > -
> > -     usb_fill_int_urb(nct6694->int_in_urb, udev, usb_rcvintpipe(udev, =
NCT6694_INT_IN_EP),
> > +     int_pipe =3D usb_rcvintpipe(udev, NCT6694_INT_IN_EP);
> > +     usb_fill_int_urb(nct6694->int_in_urb, udev, int_pipe,
> >                        nct6694->int_buffer, sizeof(*nct6694->int_buffer=
), usb_int_callback,
> > -                      nct6694, int_endpoint->bInterval);
> > +                      nct6694, usb_pipe_endpoint(udev, int_pipe)->desc=
.bInterval);
>
> [Severity: Medium]
> Can usb_pipe_endpoint() return NULL here and cause a NULL pointer
> dereference?
>
> usb_check_int_endpoints() only inspects the static descriptors in
> iface->cur_altsetting->endpoint[], whereas usb_pipe_endpoint() reads the
> active endpoint table in udev->ep_in[].
>
> If usb_reset_configuration() fails after usb_disable_device_endpoints()
> clears udev->ep_in[] (via USBDEVFS_SETCONFIGURATION), cur_altsetting stay=
s
> intact with udev->ep_in[NCT6694_INT_IN_EP] still NULL.  A subsequent bind
> passes usb_check_int_endpoints() and oopses here instead of returning -EN=
OENT.
>
> Checking the pointer returned by usb_pipe_endpoint() for NULL before
> dereferencing it (and jumping to err_ida with -ENODEV) would avoid this.
>

Will fix in v12.
