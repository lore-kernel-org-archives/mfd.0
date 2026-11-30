Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031226;
	b=0H7gZsKzIkyi5XgecwlMg10++9jHFiXHRNbK6Peo66QbDvgPhvU8Kni+VvEqw5y6sE/E
	 gvp01IkY8B8rrEAX9Rzjjfq9MSbhe7dMFGkTyDnH20UHyaAMxpEWx1NPJklv3NiqxoRLa
	 LnRQhTcP9z3sqzRu6D5IBbAUofIzqH5LWSfi4EKeMXU1HIxvMAxzQ0+n65UbCie1vr8/B
	 sJilJMTGclYCNhvir1aMBqGlSGc80qLQ4jt1JG5FjS6ucCLafcQTPv7O5+0f4dMIjY12e
	 HLqLoY8NlJvQbYez0vRjUOIZ7fOS0g1WRo61GzHz3vt6TpbsRs1JiAKT80qEFxiZRLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
	b=ckJ2GMwezFkcE05ghhizzAbIkVLTQL/ldqkMqW7tvFGaLKq6X4Nupm6FcqfSxpL/HQBV
	 HTl9nr5lDTNX67BDBP4LC6HK98WcqKNFy+O/1253vgU2KCXsNIV7e/YyFbqFoJtFgO87r
	 vTFSc+cwmURfAYoeUx6i+fSR+yN1gBNOdrCM70lezZpb2m5PayZWaVXZcYD/hTGeTqjle
	 V7xnBU6tN4IAPS8nEzfqYj2nAgDkY+JribGVXDeiML/Kl18al+MaGap+JS8AIgYrEb4c3
	 Gci+MI9M8qZWWkG2/nUbt9XIfU5wCpXE+BId/MCKlaa4QPvIh6EyOXj+vXxGfD510Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EgEpSwL+;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4761606A69C
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 09:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4761606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EgEpSwL+
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso72294745e9.2
        for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 01:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796031222; x=1796636022; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
        b=EgEpSwL+2L5qGtkYNo1rAxPlYkmnRHvEItuf3/BE+Ujt1/W+qzEug8tcTBCam9mBm/
         0DtoyN2v3TNLkdFKE0z/apLGjtKubdMJPzcpfWiwNuS8Bv9tSPSOLI//GS4W5VcV+TJI
         H0kCjkIduKefQFS8Z0vqmluGXrNvAt3VSv2/YnMmzIPRXT3OhOvJ3Uwj5RF5v7kV86ev
         X+AQew3uxR2Y+iC2cpYO+BkwVNsq+8lA3UKwgcwhBlgILD0nYJXMLvQPzeNMU9NsNuhE
         +j2tULfda9GS4iW19K1KfUjeACK+dn5uM4SWencBVZBsvbqGOs4oIlQgEGtgiK3BwTAc
         QPtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031222; x=1796636022;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
        b=A1eaoziG8+nM9wbRbsHFGfnYHnb7y31gfvDx0a6HZOevdmQv6z91viq9kYMEXmPt1v
         DL321dK3dxY5uNjK3KjFMTx0YV22Dr9plJrzxlFpYkrf12izbLq7WM9x8Ha19tXK2lRq
         zV90tssQBaONp4/uEWbQFUQWfnQPU5Ib3jBxXYJZTpyAhRCi+iRcppiNmdtIfqgDtwBP
         d3wzv4MdfwJiOnt7w7k7s9dwy2CU1hlAwWHx5LjkuujOqSTSuP40XvzRY4xPV3LF4x8s
         ovB9WXOnlCtP6ZYkRF4kkcatv397L1OlGzdS9ejXchZfnT45+8Ioh3awrT5UuMCF78RE
         j1+A==
X-Forwarded-Encrypted: i=1; AL+hErEnimz01NF8exegL+zX5y47bQlAPzz40sezvD1YEdxiRgQbD/X0IKDk9aUiuIsVlMN+G00=@lists.linux.dev
X-Gm-Message-State: APuU4Z/WqTGEE6WumFqJ6TGn3QqRulEHwZKCkvHs+lLfvKvd0FIfeIH9
	r5zan60PXkgSJUmGYhSi/P35bYxS1Hyd9hj9W2eDDqemaeypWdLHIiTuAx6B3YFGAho=
X-Gm-Gg: AZFdTZdxU5AtSPfHNpuVyKJq7R8qQctfZpf6v04oekkziMvUTvuS3jV2e8ek3vYN2eu
	HXXj9XCaPL0tD8RjCshdnFOMXhrVTyrXOghlXQgjmKYZjUehE2TTP2nJaer8gmgL7U6IvZqZ7qR
	mTbsF2+OlUNtJKhOV1jTdyvbm1pw4Bdz08Pq1eIfPAZIY5mLrBKLh71QetFu6t/lU3bkOLuAwoC
	wF1pWGgKICKu9FUZtN8Ioz9gYZEpLwZJVm/NIcGI9lU3pL50M27DJm0YAzUAQkCOEfnaHL+821Z
	EO55KG+JvKmsqf9832/c0AFBuXNGPWwTSaUaIRUAYTealTt2XcS3YE4tR5ADm0sJPBAGZ2njgZX
	4VQokJOpv4YC5StCQAarcFx5Tgk4OqUgf9TTmQResSZZWLjYSSGZ89BRI/f1b4aadenWoy++BUp
	14XC8VjvmOmB2LzTUIQT08cLg3/UDa08tU6ANhpoDkJNPyRat5j3AcJCFQbszUXTjEgMG0jqeNV
	F0whCGuiibTSvwIMYGc0ot9lroov9N0BpyhLM8Vi9b/A33UKOe3PXi0IPMz+WJpvvjM7zvZiT1c
	p2jZWWMRtqzT0UTmbdFhAaK79AVoqMfvvCAzE5PBIYn3nxsCP6rDkgXaB1F5JYgxRhS1vTKOC6u
	eD7QOejX6un/ccBLj+v57lzbL4EqlJYPSV3IL
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr669690545e9.17.1796031222076;
        Mon, 30 Nov 2026 01:33:42 -0800 (PST)
Received: from localhost (p200300f65f125a08387e7f7fdd460e07.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:387e:7f7f:dd46:e07])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab6bb989e3sm64820371f8f.52.2026.11.30.01.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:33:41 -0800 (PST)
Date: Mon, 30 Nov 2026 10:33:40 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, David Collins <david.collins@oss.qualcomm.com>, 
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>, Casey Connolly <casey@connolly.tech>, 
	linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
Message-ID: <aw1BmxXL1y-JYj7X@monoceros>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
 <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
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
	protocol="application/pgp-signature"; boundary="6gqmpodsjyzi4grg"
Content-Disposition: inline
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>


--6gqmpodsjyzi4grg
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 01:13:50AM +0100, David Heidelberg wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

<linux/platform_device.h> already provides of_device_id without the
unneeded transitive includes that <linux/mod_devicetable.h> has. So
please drop the latter to reduce build dependencies in your driver (and
to not interfer with my quest to remove <linux/mod_devicetable.h>).

> [...]
> +static void pmi8998_haptics_shutdown(struct platform_device *pdev)
> +{
> +	struct pmi8998_haptics *haptics = platform_get_drvdata(pdev);
> +
> +	pmi8998_haptics_stop_all(haptics);
> +}

Is this really needed? If yes a comment describing why would be awesome.

> [...]
> +static struct platform_driver pmi8998_haptics_driver = {
> +	.probe		= pmi8998_haptics_probe,
> +	.shutdown	= pmi8998_haptics_shutdown,
> +	.driver		= {
> +		.name	= "qcom-pmi8998-haptics",
> +		.pm	= pm_sleep_ptr(&pmi8998_haptics_pm_ops),
> +		.of_match_table = pmi8998_haptics_match_table,

I'm not a fan of aligning the = in such initializers, because it tends
so be broken by later patches (or they have to touch more lines than
necessary to reinstate the alignment). Sometimes the alignment is even
broken from the start ...

If you ask me, just use a single space before the =.

> +	},
> +};

Best regards
Uwe

--6gqmpodsjyzi4grg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNQvEACgkQj4D7WH0S
/k4q9QgAtXTt/n345SjxFP7FNSYEFuRlMGc+BkBt8SCg0GvpUoAKj6sPgUpSrqBO
aFhW7wKBaAbqxYonmb9i+0JjvpNTZ+DP0xjrWqxez9V0W85i2o489RCNf668wKQ5
fknVMXNZK3K6JK8UFaM0xKdRS44BClOc/ewz+fsrgWtFUCseoKmYLTZuVMjxqyWL
YQ2xKQDvLOzVHHtLTzoEb84fkj4bspslrSf84LPvlF7QuodvjWM1iAK3p9XCSTIt
SEQ2CAqCdF95T5V2cR+eMfzNUHR435JMcWu3Yq6iYfsJDP0V7X4lhXZ39AIFo+Es
BuSiaCCJ6TTKu804w8asiSrDWFUu+g==
=VWAU
-----END PGP SIGNATURE-----

--6gqmpodsjyzi4grg--
