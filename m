Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895426;
	b=OjlIAeJbPOOu7fUKHqinIO1HrT1nC+ennswfQxluwJoGnKj4e43LaRPd1yUaDbr1IsTb
	 RYn4rnd872H/oG+2/14nzuUmHOYmUY9WG//y6pLQBjnZdJuBvz0k42PMGWpPXaPT2V7Ch
	 Cqzh5ZbCN2rRvKEVy0mTUHjNYzIF5hclx3BCqvpX44GGM9+39nRRDw4ZBKkXq1BWMKpSo
	 pUKIu7vtU9b5MD4Vv4yhs64/pbfnqR8eZRS4ThStmTEHTW6DvOz2fGKZsfEcbJtw7GSA2
	 PJWUBF/kQgeOe3r4kkotb3PiO6HDn8AL8Di3elOocgc3yRJnAGQeElhHh+dYzMGg+yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7kQeR+913/UoQGSqwkEXKa6wAxY2O8hiVintv3gvrmk=;
	b=yiv7l3N/YG3QeRRrq6ZB0VFcE3ZlZiYo16e8/8uQIpjKooz8mEeX4R74lSfScfuv1b20
	 89MEJRnKxOYjpBZNTziVg3RP/xCVWCvUyua3rwzsZpoCvYQMqm7NYfwHTlmmtki0rwbur
	 K9hmrwOv4rJ8G1MmTDa2A1m0r1otTnDWr2J7h91ASbazmxi9S8N8JoioyxHW5QY6xQbC+
	 +RFqRqPjn1kYdolEIf03Kd+Dhk8UOY1BBgsXtHE7Mhr1NUeR59uUVkB/jpQgYMXhE8BGt
	 onEyV0gFjUnQHvbPgN8Cq5wGGXGTljvayjnoAo/YPn+se2o8FamFy77rRInGADamULw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dz4Gj70I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F167606A325
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 09:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dz4Gj70I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA7AC1F00A15;
	Thu, 10 Dec 2026 09:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895425;
	bh=7kQeR+913/UoQGSqwkEXKa6wAxY2O8hiVintv3gvrmk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dz4Gj70IBTL9xVgnmOMn0O8Yjri88puDxdOYMotawHc12GffdOGpPSFGJhvgSUhGz
	 obssOPxTy6X8rAmwol5v2qVFap/W3EFWbi0XBBcGplPVecL1ZZc82mUwsjVkxvFO9H
	 UunBqhgTcwV9N5ud9QTzkrAjmjrjpxAyWFo3f75uCFz7oEtjUxoZPxRBWprGPKwrPl
	 q+74gOgPFfcASdQ0QAEjwh1X/XSPFV64jeFAEdYm68eJZoWMZB45TmF9qsFkW5AWB/
	 IbWM4FN6elr0wNSoJwmvqRi+9EYqvxB2MvQouWL5FmQr/X+LoixwCL4ySKrgmFwgSU
	 P0zZ1isi/NQCQ==
Message-ID: <sashiko-outbox-260690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 01/13] mfd: nct6694: Validate the USB endpoints
Reply-To: sashiko-reviews@lists.linux.dev
To: a0282524688@gmail.com
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261210091813.2572606-2-a0282524688@gmail.com>
References: <20261210091813.2572606-1-a0282524688@gmail.com>
 <20261210091813.2572606-2-a0282524688@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 09:37:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mfd: nct6694: unchecked usb_pipe_endpoint() in
  nct6694_usb_probe()
--

commit 9fd1c5fdb7bb08f7d35bfea72b4f0c59157eecf7
Author: Ming Yu <a0282524688@gmail.com>

mfd: nct6694: Validate the USB endpoints

This commit validates the expected bulk and interrupt endpoints in
nct6694_usb_probe() using usb_check_bulk_endpoints() and
usb_check_int_endpoints(), and reads the interrupt polling interval from
usb_pipe_endpoint().

> diff --git a/drivers/mfd/nct6694.c b/drivers/mfd/nct6694.c
> index dabd83b9d455c..b7088b2850f74 100644
> --- a/drivers/mfd/nct6694.c
> +++ b/drivers/mfd/nct6694.c

[ ... ]

> @@ -318,17 +330,10 @@ static int nct6694_usb_probe(struct usb_interface *=
iface,
>  	if (ret)
>  		goto err_ida;
> =20
> -	interface =3D iface->cur_altsetting;
> -
> -	int_endpoint =3D &interface->endpoint[0].desc;
> -	if (!usb_endpoint_is_int_in(int_endpoint)) {
> -		ret =3D -ENODEV;
> -		goto err_ida;
> -	}
> -
> -	usb_fill_int_urb(nct6694->int_in_urb, udev, usb_rcvintpipe(udev, NCT669=
4_INT_IN_EP),
> +	int_pipe =3D usb_rcvintpipe(udev, NCT6694_INT_IN_EP);
> +	usb_fill_int_urb(nct6694->int_in_urb, udev, int_pipe,
>  			 nct6694->int_buffer, sizeof(*nct6694->int_buffer), usb_int_callback,
> -			 nct6694, int_endpoint->bInterval);
> +			 nct6694, usb_pipe_endpoint(udev, int_pipe)->desc.bInterval);

[Severity: Medium]
Can usb_pipe_endpoint() return NULL here and cause a NULL pointer
dereference?

usb_check_int_endpoints() only inspects the static descriptors in
iface->cur_altsetting->endpoint[], whereas usb_pipe_endpoint() reads the
active endpoint table in udev->ep_in[].

If usb_reset_configuration() fails after usb_disable_device_endpoints()
clears udev->ep_in[] (via USBDEVFS_SETCONFIGURATION), cur_altsetting stays
intact with udev->ep_in[NCT6694_INT_IN_EP] still NULL.  A subsequent bind
passes usb_check_int_endpoints() and oopses here instead of returning -ENOE=
NT.

Checking the pointer returned by usb_pipe_endpoint() for NULL before
dereferencing it (and jumping to err_ida with -ENODEV) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210091813.2572=
606-2-a0282524688@gmail.com?part=3D1
