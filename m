Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373023;
	b=Ehqs1FXJA0QkGycJTAhjD2g54v6TZEXBbL+aVhlzdHC8ZA43xVyR6DpK/9QpGXlqH5zw
	 ra8YpJLiz0bydbaTla5Af9LZM+A9pO9ttcDrD0jsTuRQvEWsrlxt8lBfxvMpPfQmOf19d
	 U2nCEe0jy4s95FNkN0ZvT7rxaBDgPpEjbMOgS3q6KxjsMTFK2P55K0lp8uO680F31nDsl
	 Qovvx5EIXe7VyYhHb5NKFYA7XzVQQRxxoraEBAZgNnOmbDjyGsvqWDkRAgId4dFufs4V9
	 gYYRwqwTW3+Jzt2oxPLodt5Lgz4tHM1WzP6JXm+7iOZsJyOjp08aLUC9VxUvfYfvZrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aYuB42u38nDtYTvimYEnYXOPkhx1pWWI21mxwwOSHw8=;
	b=3g7BApRKHoHGFtMxo0vLoYge3hZW38IkKqeMRPrBWKJy9awA9F7k1bOICUcRGXga/LHM
	 fmfEnkuDJDMyWS5pRkAT0+toFj/RayB9VJxYCW3cuviMfsUWTnW7VnZUH0OXZ10ImrYhL
	 af11IV3WIEBTPAlTEZGTOUF8vT9N60JTGNF1VNn1r1CEbV3B1GhJzDuB7AC7E8m+0KGOx
	 CbnX8KyRdcl4b/4Z1OuNUx/HY2tqy0lasMLalsUyqaSlz5xF/91w4ASjeYRT7JAadZVmP
	 MX4VCY0GmMnukyuWN4UH98MlbzLkh/rTfwwl6ryigrFLamoz3F6i+XEMWx6S/6c8ROg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ewIP1k3v;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799A6606A330
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 08:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799A6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ewIP1k3v
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso508383f8f.1
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 00:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796373022; x=1796977822; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aYuB42u38nDtYTvimYEnYXOPkhx1pWWI21mxwwOSHw8=;
        b=ewIP1k3v98lme6EZZk6A8UA/ZUD4/65dzxe0yIZxU/5LXK/QdOnNkRQI1O9QeNZw2I
         eXMpdZxvRBaw30bk2Ipm04wLbxTMocP5pJ1xMa1FtghPPUrbQJTRxNX08zhL/0OH32o2
         4hZ7Uhcc+/cvhhKnUUAeMwP+OpEwy27QibX5koPpBfnuTHIG5AD/C7bqIksSy/RQAIa6
         d443BE8JF/NPtd5snU+Lmhdl0yHfsE4bWrHsZILCqJaZXLMSUr4MZigNB1snzZZyp2LG
         JpoC6jzWTbBeYHeQkvIs/XTwG1KkI6U7RfF66VPSUNTCEmA6/O/rgQP5F+1E7lmSPeaD
         586A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373022; x=1796977822;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aYuB42u38nDtYTvimYEnYXOPkhx1pWWI21mxwwOSHw8=;
        b=XivBdlUPpLxUzu6OYj3W6RYTRKaA9cys4dc2KDSA17wVRWlqhIojHIHlswkdJATJtb
         49pW0VDqPfDtY9wpoXsUGlhbIVCqXyMDi7uIVFqnCgm1/KHm585RJd+Xl59oYyfnwXBg
         BoUp9LoLK20ecwIP667yvbX6hW24n85XEyq1aVvZtFXBsqh/O7IH9YxA1W1WffG8+g8m
         VszfSOao8EbY2CTcGoMCe+b4+EhtwZSXhKYaBdwow0cEpmWn0eXD6c5DYJZ16WZSsbZn
         TjRir0Jkpl8zt95wdyGeRHzZ6BNzizxjywE/cPV8nZr8chCoYZpKIp86ht8+VGXmehCw
         F00Q==
X-Forwarded-Encrypted: i=1; AL+hErHhLeZAjFqeAQF9I72FfMRi1Nbw9pP6/+yhsESnsUiwenp7skki+zGcEumPcxRtN20uJdg=@lists.linux.dev
X-Gm-Message-State: APuU4Z9XP5+4uE99eH0tbHY3yOMU9nzSytQLt7MTOuXt26oylvskFzYd
	bdW/JlYEL6qEFqK73ERqTgogDvpeEfUbKq5/rwcGpNj0tivw2TIYH7prk4WGHVCtChc=
X-Gm-Gg: AZFdTZeLfNT0I59St2yzbQWz5sqG+XQeok1tMIOusWtNu0ILI/MtNni51UccPIrTLAQ
	JWOkl6v/LyKpMZGijlAluygoBRqkd1BYH7xNmfp/JYNGxPj1MEQ+5uMYI4fqMAb5ZZwV0u9/p9X
	ydszDAjJU0lWwcpagH7KBrd85pWsmyQ4VEPzSKORPL/S8vouh1Bz8Oxj66cJzHHG21XBZGEukK1
	FReOa0tvTPzna5BKEki0bSg7Dhpt9OMg+g4Qo3OYiqPQoNYiZ9n3DhJvjf/ysttxzVKTSctDQvw
	1qL3Ac6z4piYRulAnoceN7ZOvWsGP7oIG1Ptx06bMEliLBKcCuI1za3E9cSkxmCil05cxA6TCUk
	xvA+u09z7RJ3zVSH6orgki7VDI5qf2MuSAvbarGtSJu7VUP+j7ffo8DARRrNxM34QMXSQNEaf0p
	uzdnTmL+SkTHFVpfyNeDgpm8j+0QRR2D4UQ5y/twWOQfvg/+CqQBi+EpD2tE7ke/IkAMnlIRS1Y
	oWSVecFYpN3mG6UIqk22A1yKkFaf4fkOIqiBHhtyHOfmXrAWNI7YD+3uxHXOgQ2HqGsxCRY04nP
	67D5NKcJjcu8aLVgBpaZZlRXoFTBkq6b5HnlDHn3+jgaUFy6C+cPGsNqE7qHVlHi4OpKDkW5zHQ
	QvTLTFSzruI6M63s=
X-Received: by 2002:a05:6000:2b8f:b0:4d1:8b3d:7b69 with SMTP id ffacd0b85a97d-4d1ebd96325mr1824990f8f.41.1796373021923;
        Fri, 04 Dec 2026 00:30:21 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d1724ad151sm3930238f8f.15.2026.12.04.00.30.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:30:21 -0800 (PST)
Date: Fri, 4 Dec 2026 09:30:20 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Mason Huo <mason.huo@starfivetech.com>
Cc: Lee Jones <lee@kernel.org>, Corey Minyard <corey@minyard.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, openipmi-developer@lists.sourceforge.net
Subject: Re: [PATCH v2 2/3] mfd: Add StarFive JHB100 SuperIO driver
Message-ID: <axJ5xUOIotm8RR74@monoceros>
References: <20261204060623.2994008-1-mason.huo@starfivetech.com>
 <20261204060623.2994008-3-mason.huo@starfivetech.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="2m7dxo3t77bjsbmg"
Content-Disposition: inline
In-Reply-To: <20261204060623.2994008-3-mason.huo@starfivetech.com>


--2m7dxo3t77bjsbmg
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/3] mfd: Add StarFive JHB100 SuperIO driver
MIME-Version: 1.0

Hello,

On Fri, Dec 04, 2026 at 02:06:22PM +0800, Mason Huo wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> which introduces many
unneeded definitions and thus unneeded build dependencies.
<linux/platform_device.h> already gives you of_device_id, so you should
be set to just drop <linux/mod_devicetable.h>.

Best regards
Uwe

--2m7dxo3t77bjsbmg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSehgACgkQj4D7WH0S
/k5fnwgAp6XTPPktqDOXeJY2tQCpMnSi5GyGh5cpO7tVEk3wIWUapO6jGF0WUGVe
eP/N/KYoYY3fPyW5GtchCizM2pMaj9Q5x8z+NIbnUq7chS7hhln+rLS0uyV7Q1HL
qWyCZRFb+RoTb4yi5tIOk3iG9ifht6KF9XI8zmlWk+oPHeXsSTTUZ8i+kTKFgXEx
e1rufikdi8Jsmysn1jFXLtAq5U9LcrBUkpz+DuyfQbbzSposdjnNMHf99nsIv60i
8O9exqv5hNhX//Gy/vh3MFjTuy2To7ioXqRKoIoggz+3D4e0OTiZma1TwzUj5803
N+7pmDs8egrjnyYd54LiwC0imF2rCg==
=ujmG
-----END PGP SIGNATURE-----

--2m7dxo3t77bjsbmg--
