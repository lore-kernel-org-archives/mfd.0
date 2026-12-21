Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840273;
	b=mMn9Tl7EcTdpNJgIjKEqQJRlKPwCldCZNNJ+J8xE4m5ONblLDzFv7KIiUoPCjjV4HPNK
	 rFMvVsgTI8p7AqNl5uSwjoPJkOpcy5UvEHWxJXDNd4Vsq0TzkXNwTBKbyGtIERqpjlNrP
	 3oADHBENIODkUnqhgNXbIFGLAXhDt2PncOEzfRO/dxbok6eREftq3v98nWaNt2JwQG4G0
	 i1veE2qast5DP2/7jndKPvjhGCs0sgvxetHvxY9kH93a3xUs72wv0ngbDkuCI/SBJLtgl
	 uUFxjxtxQE6y5CdPIG7DVU+kUAM9pcCuIdhnlS+6b6h+lJWCg2oP60Jam57cAcFpx6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=z3SonMsedInwLzEdXbwtoABQ/uq0Uwn5U7usLS77fRo=;
	b=KhwVHbf0pLtgneMMGEBtCVT9hpyNKStzNWbM56w7EZF0DfY2ItANwxD37iSD0EAdzYGV
	 hRNa6ivLjP1jg5U6gWn3V1mwB12ik0D2xj5dRfai5WfTPbjRU9Oz8w0ZxlscTRrTDIB35
	 nh9Aj4DsVRTbYPFpPjTVAnkERATqbEDjXdrq/TcES9GqVSQ3U3rMqLobZjC18bs8FQsXp
	 4XCQOrRqgryO9J2EUKP/swG1WqFpWZH/YeV3zXgweAJh6yHFPJleGRsFjrcbo2vf2ztDP
	 ZJ2q7vFUrXdJKwYMwbDMoXTPKs9KQS0EW90zRvWuZHmFWrgbA2MtKUKQklbLfxQoWhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ScXJ6qO3;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6D0606A338
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 08:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD6D0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ScXJ6qO3
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso9286325e9.0
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 00:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840271; x=1798445071; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z3SonMsedInwLzEdXbwtoABQ/uq0Uwn5U7usLS77fRo=;
        b=ScXJ6qO3gYHx/12aoQKS39L+leik5AGgtyr8GVErZZ0X4bhFX6KXooOTlZR2knXUNm
         lafbcZbimLNRfuDPfoey/vVdFHmKbtwS+BvBeLA5e4Byj71LIxzAmXaMTLYFS0JS8N9r
         BX8jN9IGRVmaRHfBqHdTDbPi0sA/kwH4VPP/4nVqT3b2C1FskS/Uzxd2daMyzFKp+Ct2
         DrQDQpzghmII/8d7VYJfeHU/QO3LFXj9G2j+HgqbLwh9GCb9WhGcSG2z9ohwScGcRpS8
         U3e/aHRoo8/bNOw2RH1xAluXVtYHvwRs26NIQn9NQiieUI8G31+WUZtiKEIAc9jOcDfq
         C8cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840271; x=1798445071;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3SonMsedInwLzEdXbwtoABQ/uq0Uwn5U7usLS77fRo=;
        b=Zp1eRrhrBMbRlYCTcAXJKG5YlcO6zPC0ziZu/do1EB1iVRnZZ8j1DQtcad8p08EzN5
         gN30Elb6Pg/ePgIu+cTXrLEfmyprgugUFa572hqw7pJdBKq0P4dZqdX/02zi6r5Wto2k
         hbUQFXN36cpeaYdjAe/9jGSSjRhd67Rkuv/inwybvtxiCh8m0kNH0AqsUtvz3nUTPjkp
         W787ec6443t60wl2sEmoiTwWtlF3SnZJRLEo4BHAuQPgJWttfsYiZJ/Ut8i/zwxHRlzh
         6Zjd6XrIIeqlqaR/g3DS65W6HGnPS5pQfXf91s839wvycxhTz1VLttY06DuBUyNo7Nog
         S7Dw==
X-Forwarded-Encrypted: i=1; AL+hErFCIC0GWQuTpMQYaOWmpB8PEKu41fEmXNJ1DNiZ2wLxmMvPQm1Va8UWnPwJfpPJyf6CXkc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGrXb571wqPXhcJ9ZBoeZcQYLQLOQRZ+Nz7SxV292tK/dnH+H3m
	TzqHCFUwd+eu2MGrs9UimGofZtNzTz6NcYbNnIy4hzy2arQM198EKUd4Gdq5ajt4S3s=
X-Gm-Gg: AZFdTZfWrEoUuQhMyky0nE4eOejcxoHz13fI0kESenJfOrIco1WeF6m3lrizKFA9QgZ
	6GhxFF291sWZBMV/XJWjtZ/lpvtYHKRm9mttLkUKXvfDJTzp3YbuNcP9XSnTWr9c+G3+hSWPbZD
	pN6BQ2i2KvWAV8O/XMNk5Qv2pkkyX3xgZPxiHgAqiobwWXePDfgscZhPB/xvIuUHPX1BZKy/0iv
	pRJkXH/SQuLYftaaK5vjcYO1T1K6Xo7QGjknE/QYYIJcJ5FG5xWkvHSqckzoczO9u5Z8m63AyHX
	FqMfEXUhR3KPadD4FKDxEPrINcDRWrf7uM29kX7QKTAb20xIT6krBAsGmMjGKz4DB0KoOXxtU2/
	OfkJhN4o8i33Vd5RyHXaQaDn/T3PG7P8O/mjHW7V01lSqSVjaz1C2wlCsVfV7SFCUAXLhrUjlys
	acBXs37DYKYaln8ubcizpB+CeFOxIYxuFr/AAQ9yoa3LBVjiTiKI6AgvNoL3OygFiBB6m5HXKLE
	UEtLxWlziHLAdeDSI6BxSjLGvvBUIcKBQeTmUoXCrgiPHPoqHZoP55qtMnrtNSVlg6yN2cwxlrr
	C/7EJhPRG6qeENABRV7jck98sxjSd/TEtflO+nb2u0rQNUM1LCBe1xeX2jqwZswV+LGMlOulJMO
	tgHGxZHnkIKBSN1L/MSBVFlEip7yUglIieItOOw==
X-Received: by 2002:a05:600c:4ecc:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdb28b8133mr109556835e9.31.1797840270825;
        Mon, 21 Dec 2026 00:04:30 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm159001695e9.3.2026.12.21.00.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:04:28 -0800 (PST)
Date: Mon, 21 Dec 2026 09:04:26 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
	Konrad Dybcio <konradybcio@kernel.org>, Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Marijn Suijten <marijn.suijten@somainline.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jordan Crouse <jordan@cosmicpenguin.net>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	Jon Hunter <jonathanh@nvidia.com>, Romain Gantois <romain.gantois@bootlin.com>, 
	Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
	Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
	Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
	Yassine Oudjana <y.oudjana@protonmail.com>, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, 
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 41/70] pmdomain: qcom: add the SDM630 GFX CPR4 driver
Message-ID: <ayjc6_HlCSsanj_v@monoceros>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-41-34de6f321794@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="u55gmjnuyawbpbtd"
Content-Disposition: inline
In-Reply-To: <20261219-cpr3-gfx-v16-41-34de6f321794@oss.qualcomm.com>


--u55gmjnuyawbpbtd
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v16 41/70] pmdomain: qcom: add the SDM630 GFX CPR4 driver
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 01:12:07AM +0200, Dmitry Baryshkov wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>.
<linux/platform_device.h> already gives you of_device_id, so
<linux/mod_devicetable.h> can just be dropped.

(Background is that <linux/mod_devicetable.h> is a dependency hog
pulling in stuff from several subsystems and thus making your driver
dependant on all of these. I'm working on removing that header for this
reason, so it's great if no new users pop up.)

Best regards
Uwe

--u55gmjnuyawbpbtd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3YcACgkQj4D7WH0S
/k70JwgApyHg3tqEyrmJtYi/TsVYE/BgAJLdXvSHkbXf1BWTul7nz7L7YHtnfccT
+mkMVRNQDauX/zR+Jjo4EessxwMOo1205VxodM8EUunQEFNufato7ArsNi9svm8k
CjCsla4tGswXrB2KpeVP+lQVn1TEelB9WCZ+mQVQ5Ga4BIyd6UZnpQoYmYpf8wdE
Fw8a1CQR75Om6tWoDVb4e3dpyRkJcQmVccRXZLVaPvvxQFbUVX09LW7FZ4x847++
Zuw6zlzfpkNQsZpUUKvY4uZk6mwY8RsP75ZrFJRsQclgmhiKBwnpKwDbJaM+7Ber
1tAHM3Ck0CvOhtrxWF2gDawHdeQOnQ==
=V+Ar
-----END PGP SIGNATURE-----

--u55gmjnuyawbpbtd--
