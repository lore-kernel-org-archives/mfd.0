Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840585;
	b=TE5teQlfbpZoyt5eTl3eKt72JSyK1W7NIVD8B1IHMKOnq6X0c/lSRcHbZv6ep7TA/nub
	 f9uqyG93pwaZix+izlYklzKpI9F1CYSWEYqlDvzSnre1QH60RQSixHpGzLMTUSWsyvldV
	 Fw9KuFU5sn2R8iznEJIxmtQhjbBZwAFxXBCOBGsSyArOmYoUsa2AGSYsay2Ce5356a+hB
	 9bRUZRAO0FybO8MSLi21FKhfWk+rKa75vqJn7B352oos7qzQfWP6sM9stm2aenFQ653+B
	 0ZQA3LiqWVsxjdceFaY6fOamUQXo/boiQmjmH3Ae/ubCq2YVw+wWl6/oYPiKN5FD/IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=irUNxJjUvg3/U+6ZrEOYaYmtlpkF3rd6C4AElq5v8pE=;
	b=UBKl4wlBpnD+kncDMycekypQUo8/NO3wwZvakVGj7bQ0gmt5lz0Yvia3VDTrDP01dLeN
	 Oy1Lnhf67l9t2FSjdcaBpcvGhsNtoznhW3fXLsMKzo2bMcpEV8WqPyS/z41AxIkIJr2QH
	 fWAbqVgSuwtgHkkFInNKwMp1qEyHI1j5bQCRvszZC6WLTtZwSMXa7GlTlJzOBR+F0bAXR
	 BLPjOupYjmjjosEqEs4qVFZZjNumvcr2akhQ66oOiiQKFdlMkzvV2TbjatBYljP9Keqsf
	 8BM50COfrI3mh8FDa6aS6RDj2s9ZV/hu1tGWZIDbmmMbbJZMUTI/0tLT+YGYb5AHZHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FKz+uHqN;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248AD606A339
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 08:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 248AD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FKz+uHqN
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso619964f8f.0
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 00:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840583; x=1798445383; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=irUNxJjUvg3/U+6ZrEOYaYmtlpkF3rd6C4AElq5v8pE=;
        b=FKz+uHqNZmQFGDFwFHkCUsR4LMoyhQKH2j8cY1ikYlMK7tL6x6fDsszEcpqYqRjpkn
         eV6A0fRp88C2IEqW46SDaQeuUrydTPK1k2eyzKELd/UXqtllZXWVMRhlh0TzmBk9Qtti
         GA466WMIV0AqVuB7zUjkhs0l/46RrI/Xp+KsKpGLcaX6LuIo6A+mFAh5uxlqeeE92sNU
         /7ZHlPJvEDp/5ii5yNMWjfDA4BjIrCsGf+ErTTKPTG1oWQToVu52meQoXgUId+M+z/bE
         si0Uju5pt4Fh635Enbl1eIZvxrIZSUkU7q3O+lLlPqUPoIen50kpAv32TtR90PhaCz6/
         ragw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840583; x=1798445383;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=irUNxJjUvg3/U+6ZrEOYaYmtlpkF3rd6C4AElq5v8pE=;
        b=hObBcqyy5qIshrVjP49nRmH9chkCZDd1vdyZC0ymGYSKfb+zemYvus60w2JSeeZIcb
         lM+dynnzNKxHcTieM779bjwX/k0QidsOOMv9BsnRKxbXM2UFM/S7AYGJ3TxATYPLdPsr
         s+CzT7PTX6KIHShyYXK2zgGvXoV90USriQ+E2IJbZ2XWr9GeNCBZdO5pxE3+rac/lRmm
         vSeA+nzw4/dOTUubZKeMB+t+qt/axgmbd5cvVje+CtmLTdTdrqc6t9Xq5TRr3wrr7AIh
         +oOd1aPFfVly8RFC6wWu/sPJjwdIppdhbICTIiBZabOKKZRmQRJFFksLC4FJe2o2yaLn
         aj/w==
X-Forwarded-Encrypted: i=1; AL+hErGECfaT2XgJryQHHx+414oQKNoJ1Sd6E7+0l759+oGIKM+w9TWe7oMeOyCJbGCV7CAKKfQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uFIefatzSiif+qVeiRd2ldWwB1NfpLetE3kPu3D7Vqy7HC2DFs3
	SWiwwi5g5KmXBlWIJg5RQNfepiaQ3yBR+JOQ9lF8z0I6vOVuBIq4lvbNndtpQFgXxcI=
X-Gm-Gg: AZFdTZdmaJ962UdiGhl0Qq7GacMx3+rHXezp9653RTDtYBObEb06i29JvAnYc3u5deM
	K5MPWjQd64rywusdOjJvoOPq4RcZJ2thxrtuSWenIltu6pVDol7ICIqO/iao8ogzaF2aHtfpgsn
	rMR7+tbXCOLe7ejl10buHIFolusJoQ7Hts4xRvqg44Iea7QT2rlmiYoYvJSSMAewB9h73EMIi8y
	0AI6Rj4Cq2JDlIQsm5L0QSVvdz55q5MNk23r6/d4UuRoyT/fwKSedVFRP44OSjeuzqGoidprAwu
	bB7FSoX6p/0AtgGn0WSHGmnDK5f9b409qgCW++QC6MUgYe2xqO7nWaGtw9EjXybY1L05cAfwsVF
	GPtMEiEy6Ulbw8w64tYjMPuBMjJ5YHOw9drr20qtAecgNQBuWXhwdIWXWSTfNMrsRlbgqasDKIP
	A6jSmHgIZ5x34X/eaK4fHj2sQJYdSbgFqjL4KmdrMyLwSinZJgN4PBDymB8seb/W1fAncQCaBgo
	/crRGj9+zDt2KU38sA5bVfkvYlE1LGJGbd+ELZTrguSRlMUiGWq8ZFilc23HsZVabIuVnC5lE2o
	5nWeuHRz3ISWceI9VBRAYUu5DaG4XDVD4/Gr1JsQ+eB7kIQaclnSYex0csxILaIPDwlifAXs1N2
	jMst5zemj1PFpiFtSSkRMZogxhgK7vhKGan6aSg==
X-Received: by 2002:a5d:5f01:0:b0:49d:78ad:a2ec with SMTP id ffacd0b85a97d-4eef5a465cfmr9110453f8f.25.1797840583629;
        Mon, 21 Dec 2026 00:09:43 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm15477990f8f.33.2026.12.21.00.09.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:09:42 -0800 (PST)
Date: Mon, 21 Dec 2026 09:09:41 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: jiangtianyou189@gmail.com
Cc: cw00.choi@samsung.com, sre@kernel.org, krzk@kernel.org, lee@kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v2 2/2] power: supply: max77843: Report wired charger
 state
Message-ID: <ayjeb1LdtSLx_-5I@monoceros>
References: <20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com>
 <20261220-power-supply-max77843-charger-v2-2-d84ae3806cad@gmail.com>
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
	protocol="application/pgp-signature"; boundary="du2je3b3p2ehabv6"
Content-Disposition: inline
In-Reply-To: <20261220-power-supply-max77843-charger-v2-2-d84ae3806cad@gmail.com>


--du2je3b3p2ehabv6
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/2] power: supply: max77843: Report wired charger
 state
MIME-Version: 1.0

On Sun, Dec 20, 2026 at 02:54:23PM +0000, Jiang Tianyou via B4 Relay wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> is good enough to give you of_device_id
without all the build dependencies that <linux/mod_devicetable.h> gives
you. So please drop the latter.

Best regards
Uwe

--du2je3b3p2ehabv6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3sEACgkQj4D7WH0S
/k6JUgf9GeaHqwChZEE8Owo8X1ecLFBqbxajS8sTbEOyPv+qSO0l5LpjpL6+RqtI
IUKqb4ajgpHcu6v1rtdG2I2RLO4zl4RrUFsFrqJ340+uxsf5sBwxC6ndCLnAosBm
GI8avrQOf3Ja4B0mEc9mzEoJ5vCzPxyS2iFbUZRS8kYd2gbFtz9imrnAPpy20KaP
/Jj2nS7ogbZyS/8pK0EoZa9Ax6eWHjXR7dQz1EMgyVpBZSwMBSXcrwkdTe2rX7MQ
vdtRln2oWku8GPxO5SzNIx89+QxxGjidcmjD9uhWKtXsg6GihmZ4OvYOPkXC0w85
+COdBw+iezveTTyID85w6TWL8BOWIA==
=uDV6
-----END PGP SIGNATURE-----

--du2je3b3p2ehabv6--
