Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280408;
	b=dwQTOgxu5xyzmQi/aQa+u0ELltfBSqxiKWvuSThbUb3TlEKR3nGqMSRm44K5vR/WrUwO
	 4KujKXSI0SGbTAFFmmoOLPUK0qf9FVPMXNJ2kxTP5cT5D3t/x4n1PmviY9JpKUT9kw9Ao
	 qAOnH22MfZLfVyHqDzMW0iqJRwFb0Mm0nCn97LqzUMWU/wj2x4+2aLoXU1XcZ3Dnjnz33
	 b86JV6x/2bYVDbSWZuu6fyJwnmYQwi/6bqfYr5LyBhhWfOyB8Rl8OnM3O+9n5euYslDmk
	 u6G1tEZvtLxH6dGv1bok2HdXQWNeapi68DeoWTZ6lXvPq29sJhJVsmeh2tqSptVLBnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
	b=hHS+2WYEt5Ised1r8jrLgsEeFzTyKqEyax171qGTWwmw7mTFptRu2auVVLRBIZ8rrfiU
	 QG4pbq0tD9DfVXd7n6zX10e9v9uHIMrcuvLK8o9fanx5Qs0zL2WNGHJ2ZWpJ4ZIbzBjOv
	 y8puSNi5DE6HEzQMhgoibUAvI4ji/PfeqthEcDqGE1UhnrdHc8OrLQ34AZIt/PgacYHPz
	 o0EWGaNRQWVJfNsjVkIcVj/jZ4VLq75AB4BikUhCnKghcSereNhuYm999KgEOqL6GhXni
	 6/qrkBe/AxlwwfnIWboUeGUBel+FMVgdhGu9/XygjfmZY6UpUcSpilgkvE+LgBsSn/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jCRIHN08;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC2DA606A32F
	for <mfd@lists.linux.dev>; Mon, 14 Dec 2026 20:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC2DA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jCRIHN08
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso482f8f.2
        for <mfd@lists.linux.dev>; Mon, 14 Dec 2026 12:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797280406; x=1797885206; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=jCRIHN088McD18qmKyKlFjpaj/RkXF2cj8qmR0rjwfBEivvnjVqu4cnbd3aviLDgfS
         BItgteEbTZUbNmLqurAGZqEyU/LuJG7V7TcEwyP8pw2Caq+fHnax6Q5V9WTpxDrvW2vq
         Dgr0WEhYKzjeH5rnBNdKByc2zVe7nkPfkUckLh5qyzaajzcyhbuuQH4gWIa9BOxGQ978
         TIkLlYlUEX4X4/hCdcgyrfjFqN++JCrbUywkCMqhC5kfPztOG2gLQ8SqpxE498k2avHz
         s0zr1hAA5zN61WGyCjo7fRxgwgMCVP//RB32PqhtZrPMRhn6p8fZsZ5UflCJilE2/uon
         ezoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280406; x=1797885206;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=MlyXaPdWmDt2Sgx90WCWUOEyjuWPU5uiniLbrkQDBgbEbvMQvQMZjJcj+ThzEGj5Ap
         M1ddHNbfTo8dbbqYJ9DwnR7VitFABdjyGeLCtb8XN6Fl5b3w3FwIRm7fZC23qXVlBrdm
         93YU4RSyco9J3WS+dzg1y7N7z2EVM877dw+iLtynINkLmXGeldx9zzsPTQX8Xr0NSwBD
         pGCAIsHQpeHllG3rdTi/X9HWgt6iVqZZ1peMn0TLm2t1spQVXiDWd3r2WoNyvvGSGrx1
         SWRN2DNWnAQY7Q6ORKY6wrKagldqtSBnLr23EHbkbIwZxOiUX1G4zqptTAUUO/b93McF
         jN2w==
X-Forwarded-Encrypted: i=1; AL+hErFdsN0DnwsjsRr97lTE5KdZiX+J+UmpFNPDFCSd7bKBIY56yY9I934Au3cAoNuV7zy3E2c=@lists.linux.dev
X-Gm-Message-State: AB4q+uGVqhj2Uz7x8DBTrLPW7BmZK707K2Ov97PBoQg43vfp8p6QE7nu
	uQRGFZEZdvtWHGxUDjQQgMOEer0B5YZtGQGhYqKefGuSnXNR4wlhkvV+Quu0SvVBCNE=
X-Gm-Gg: AZFdTZf7Z84nkBGyX4NWZpaiMakqr2JavPPhZGq1uLltL7R6Lz4IaD2CgzOeMLDgqon
	aMTgCC49pEdi0wb7bHcMLlEznGrIwGhGGQJixG8DqhXMun72SXLPqXPTkpe8VVWWaAO0Yx+1huH
	vm0PWlom/DtTeXZGVSuUW0Yx4B7PAr/WC2XAmYfvrnxo6yBJ4QbdRu2mo5txI3vMTz8hywIShyc
	wwShX3ZK7bjntggIj0Qu+a7oZguOqlpERW94sFMsyo+xilyDGBjdrQr37St/UZ4RlxInEzaD1re
	Cy3S4IOtWuk/9qctL0E2IG7Q19PK/wWvjOa4jwW2JiP2TCqGnkCGncOv0Aq0YfhopiDvCTa1RIz
	FX+crdYF9w5obYTDDvhsP4g9ztCYXCoZ40RsSgnyvtAzngq7wbBm87R/tAV9rrONA55ChZ19V4h
	MRduz5v0dgP2099vK1XOUyogQtnduLcOkQUzO3CRFdj19i7gUy+KUhF7xF1EPQdDW2F6+nWaWFF
	WbJDR+ZaYoxroC/EIT3peEFlUpL+NADi68GZ04qcb/IYmW5Zg3smrwGJlyIjUDvuIGZ+GFuB97d
	9Tie5saR/2qrmWyUhQ15AZoeSebdOMzlwF+ecro5t4qt62vWVG42IoI=
X-Received: by 2002:a5d:5d04:0:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4e4e62ee3d3mr14340965f8f.49.1797280405993;
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90478808esm235895f8f.45.2026.12.14.12.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Date: Mon, 14 Dec 2026 21:33:23 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: venkat.yadlapati@yahoo.com
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Badhri Jagan Sridharan <badhri@google.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
Message-ID: <ayBSESG6r7Yk4n3y@monoceros>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>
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
	protocol="application/pgp-signature"; boundary="vvgclze7rhwsdya7"
Content-Disposition: inline
In-Reply-To: <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>


--vvgclze7rhwsdya7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
MIME-Version: 1.0

Hello,

On Sun, Dec 13, 2026 at 10:20:56PM +0530, Venkat Yadlapati via B4 Relay wrote:
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/dev_printk.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/mfd/core.h>
> +#include <linux/mod_devicetable.h>

Please don't' include <linux/mod_devicetable.h>. of_device_id is already
defined via <linux/i2c.h> and <linux/mod_devicetable.h> pulls in several
more *_device_id that you don't use and that thus create unneeded build
dependencies.

Same for patch 6 (with <linux/platform_device.h> instead of <linux/i2c.h>).

Best regards
Uwe

--vvgclze7rhwsdya7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgUpAACgkQj4D7WH0S
/k7/mAf/UmEYa9vNIk8qJ8D7gnmxxO8CA+7bIfXVMtqcbCtwZRp5LFYTRNtv52yr
UL54y7aDeU66D0r1TbHDLNUQiQGIVaNI/njCqH1/zQLAWbwfATFHGZp4khl/773C
Xtd/S0zsiua/EdeqA8b2fb1gxF+kfa3hM3W84l/zFIsbS7p6nG/4nHizZVT92PuP
ZnaJkMxnjaYBZhsgdnKbpeO/2VVa5AVjSHvEZWHsAhntejD8Z5yIgS8e5NnW/7rD
FdYBFpMMFXrIl1igena+/2Fw88dTMVrt1weYsIpAQhw/awpNeFdzYEuiUdZ/Xydh
CBxLI8lOh4bVo7rs13swO6iVZXme/g==
=UJ5+
-----END PGP SIGNATURE-----

--vvgclze7rhwsdya7--
