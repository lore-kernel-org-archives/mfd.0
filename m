Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840658;
	b=EjDVsk+1qrkUARhTk8myPaUAjCK80Y3z6oggOdEkBm60bS7nN1lSAoqH5cwewtI3ovH/
	 w0lDm2teo2fNsWwBKOmac/UP2GMvrSVozT4HLX+9V+hkGTNjZJPkFokZKO/RimtKJNZYf
	 eJUiGWpI1U0pdLmDLFe8dVJudPfS8kMiNzIVuE9bfNzD/nwZsrfBw8bWOcLNsg5a4wlCl
	 HRYC2m6MU+s1Pu4ixKCv/EPoGxGKi5BnkOjlDfWnxodu6AN1Xa2QbziweuhDfZNfMY9aj
	 dJutOozDmbngCDNf5btXENZbx6/Pz6az3zkGiiWjJ6mUCa2kC2vNlqfwIoWI7t9U0Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aX4dxmtk5ChjeH+fyGn7NZbcQSCJLyFA4U9WpOYLw0I=;
	b=yM66Y6OesPca09V9kVUaLU1yqKufiaa3s1VTtYkuuqW80feXYKd5BWR7xLlmbfQAhC44
	 AqIjRIzmQ/O+hDrikt6ghvqRsfaACu+9D4kGV2y7FYZmwtns3Xpv4CgyHR/tV4NQuV+U7
	 X8tjuq+ISYkTDvWFp1Z+jFC1cRmm8hxgR7KJpRTN6XcDP/MtccZdSwJAYFQ1GJohvhpjb
	 ddjDF101Opsq77pVi3Q8COdYmO6fFFAs6Btnco19ClC+WbOjFvBPvOAe2xpwDZH+s9TaA
	 9qPtKYLIho4UD3Kf7qLq9EwJsOuOYwa1v8/4CbCg+yXo5QxRdnWwmOqfw106GG8S2Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nJ6eisUi;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA86606A336
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 08:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFA86606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nJ6eisUi
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so689462f8f.2
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 00:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840656; x=1798445456; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aX4dxmtk5ChjeH+fyGn7NZbcQSCJLyFA4U9WpOYLw0I=;
        b=nJ6eisUiLxVJ0QfyEFskH+spOLj9RUNiEPG6CTj0rOQk6VC6unxAJNmyIu8vo8pWU9
         bJfB49OoGyXDTQ8QgffPdILWRuPd1SEl3/RHvAmEdV9QrCTaN/Sen2CyRZDxV0XHKS3p
         txwvzp8GxmW8DZhH43UjxffuHT/Ekyg0Rze5Ebo1kVkfqlZeZhT/GIBNgjf992AF/i5F
         klXPDVw9Db/1wQukM7VucyjtYWivt/wKb9YQXx8pypqeyXF7d95iDDobJUK4eJxOjdj9
         22lxXAsML3MBLSRsfBgPPyF2y6wWty9/SCmtQjId11e5lz4+zmyubpJC2qKB25KgTTLF
         ymJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840656; x=1798445456;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aX4dxmtk5ChjeH+fyGn7NZbcQSCJLyFA4U9WpOYLw0I=;
        b=iUB9wrHdj9rvEeRmxUmryb1EKC28U8e+FttmD2LGYq3Oqnv0U8wyXJgpMgBWYvgmzm
         HLE00d6+kp6JE18zS4w0l8dkdpnpWMc1Wli3iAMAKzvX0ZNuh58yB0g2qQNQBOE/y8jV
         INqTOZexPBQ1J3u8KC8ABsSoxmm/aA3kDCupRI7oW+QbsBEVtLRyIx90XAE3wBkd++Qw
         2S269O7BLwz/HNsfYgKVc+G/aiH6KQSp/C9+QJa4pN710zrGf6q2GtZppG9556EUeIFk
         Rc/y4u/885dZVxAXooH/7ytC5awlF99LKhP8fLMkJmisvv3LYrthPyAoauvtLYnVDXU8
         J6GQ==
X-Forwarded-Encrypted: i=1; AL+hErEEb3bo91nr4b5arYF11nvbkfRVy6g7nDIkyFxtTLNtIw/cjYujPbFLfbfIIpGzTWOsGF8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFZ/XsBH2rHktq845Sh9oTMMmZxJ1kbjStj5pDhiP1UZaJEgMVY
	392mUD+bLYZkKxrHEbZFai9BZApejn2PT1k6BnvmG0esu80Y1peI7A/n2y+oyQYdisc=
X-Gm-Gg: AZFdTZfku+ATb5+sH/deXFMHGXjr4EnLR7xMrNRCg2Df80PmxkwyaSAZv9494FXscU3
	0LdwZslQ7DcceLd1npH0eP89jvZXNI/EoXmRBGY9gfbqb5JMVDGh9XIKrba2yjIJGlZBH2au2Rf
	AbFliDxnnRuBgU+Cu76Tg4saq4zPV0IMfTwKXTa5WOYtv/uJghOavfEJGleMWsHaQo991QZY3/D
	Jxr+0j9LHufVa2MeJ1RbGgGQ7BxVAHHQJ0eJ4CD/LyvGwhqUuR2ZQpYNJZpb9XkACxCXFn842C3
	tH9EoY7hL+bNbkrBxDYcSTA5VEHZHQ/hjOEPGXrsUGW7p7uGoOTsVpdhz20LjIYDlV3TsCWskXM
	Dl7BKka3vMNUaw2hdW16YQ4xXbB6VnYms88Y+da2pYyDGc364+jxGjkllEKIclSlQMmkYJOROF1
	Ir50jC+y4oVTbjdlwqG014Wws1zEWQCRSt/FegGdr2j7ZdhesgYJiLj7DQD5loFtewp1JjfWwhq
	fAxYjRtBlPRNsFDJXwD5ut51w3hPdqSZZezkfcjTsC50PirEZ7j9ZqsR44vCwyty3qIa2888tJp
	mkZYuaE5fFDS3mKfxG2U03b/P5QKCZyfqOcRpPcWceHPEGqkuU42DftnDclWpFJ8zbbDgdv517h
	ZhGcDpVsZ/9o6gZXO8ORi65q/cQGu4C/wvkoDGGb6QHvtWAzApcOzBM46rHY=
X-Received: by 2002:adf:e011:0:10b0:4ee:6878:e2de with SMTP id ffacd0b85a97d-4eef349f648mr7277556f8f.5.1797840656115;
        Mon, 21 Dec 2026 00:10:56 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm15887079f8f.17.2026.12.21.00.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:10:55 -0800 (PST)
Date: Mon, 21 Dec 2026 09:10:53 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: lgirdwood@gmail.com, krzk+dt@kernel.org, lee@kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, broonie@kernel.org, 
	andre.draszik@linaro.org, linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] regulator: Add support for Samsung S2MPB02
Message-ID: <ayjeziTgMdfidFoG@monoceros>
References: <20261220-regulator-s2mpb02-v2-0-cc370e902cb4@gmail.com>
 <20261220-regulator-s2mpb02-v2-2-cc370e902cb4@gmail.com>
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
	protocol="application/pgp-signature"; boundary="72ochaaup7okub2b"
Content-Disposition: inline
In-Reply-To: <20261220-regulator-s2mpb02-v2-2-cc370e902cb4@gmail.com>


--72ochaaup7okub2b
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/2] regulator: Add support for Samsung S2MPB02
MIME-Version: 1.0

Hello,

On Sun, Dec 20, 2026 at 02:54:31PM +0000, Jiang Tianyou wrote:
> +#include <linux/i2c.h>
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> is good enough to give you of_device_id and i2c_device_id
without all the build dependencies that <linux/mod_devicetable.h> gives
you. So please drop the latter.

Best regards
Uwe


--72ochaaup7okub2b
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3wgACgkQj4D7WH0S
/k4aUQf+ICjWrqWIP4hbv/a6QwIUcWGbgfhlyWc9YjfFSI/zuN/7xc/obX8cJADQ
kOiHfrJBgstYpsotZC51rGjMPKyTi4XYozs/czO9sHVpVIPni6LxhQmQE9oA8v/4
gyiSgsI6QWGjaTSmK88/E/pavoZx0qGXp9vfmO6EofYcKNcmiG8Z3+b00cJQ1eva
dI7+lMb1jIQhajEBPpADdKyd9sNmSIY5JQj7vxgJ/6FQIHZuFgRJK9tWp8W6Cmus
909rewUmuBzMy9tVrmcAGPOpV8X796DVL6Jhdl5295EuapqLHywOhHmlOwyEe3Th
nblb0b49tMO+k/jWkjiq3dWYNrhuGg==
=wj7/
-----END PGP SIGNATURE-----

--72ochaaup7okub2b--
