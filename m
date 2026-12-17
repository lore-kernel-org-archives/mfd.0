Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507182;
	b=R2gQRQuXly1818qX88NQdQLxFEw/qtUrlEGWv/1ZWQpm0Y/oJQ1pQztjkwZCK0i3Bi5B
	 O2w5Ma6JyjzDLdgFuNiIBcXUTWIlJJjRkxYiHdISC2j2lUgNowQSYjQveXF5b74P3uI7t
	 07Ph46ficzBe1kMjaNJekzP9uT5J87hTAGKGdOWNfJ5CQr2GXqZzbUOJxS0mqJGs9aJp1
	 6qnxML5UhuTt1MpxABkuI0gdJeG5XW19irqF41LqukI4znKENjIIHIBsrXi/0iXPh0N9h
	 3/pWWfjjXCWXoTq/T7+r+wTu53gQl3LZuhLS3kl3nj+e5UVQ2K6jUlcbdf38XHDANYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=;
	b=kpizkSbBLgP0i71WD1wJwa38WphGJq+LdqYKkZg13Ny8YJ8rladKn82JY+bH7xj0FA6C
	 w+BDPCDRxUpcM3FHLo2uJlzhUXKhtbJtqaxOgqSydQsK1W9Mm2q2+mOxcZXkcXXu7Ubq6
	 qGqbMYxMCX6W4GTVrxHm/fmWAV0+CMoHqJ69HsKXLyIBBYuUGHwA4O9AeLD2DLlQrqLIZ
	 C/PzaOMN47cKvHtY1LZPGXIuj9RNZSuE0br5k6zfV0h6QbFNMGK6JCJ5Lt0lxTan4DLaz
	 rMurDGsLCLYT5gvMTV74JQNlYUnypq6LkR44tgG6MAjB/+cg5bJCC7OSjk6JkkVjJLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HvlQYpjb;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE47606A32E
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 11:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADE47606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HvlQYpjb
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491971ac844so489085f8f.2
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 03:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797507180; x=1798111980; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=;
        b=HvlQYpjbIC0JEk64DNgPHP3480XJxq4EAjroy1D+xn2iVAQh3zmN/t5+9c1NgXyPJ4
         jRDU0Ti3pKHUGCEB0V9U3CXvD/tBhamYUR56OoxM0xpWgLGxViF04+Ib3nMvpSdSBvBV
         mF5PEecjJzNi75je10r5NcEYerilOIhTtpnTAFFNePEdaq6+Wyx77+T1IApzS63K5MaF
         dx87qM+4sUNP/+Vr+sGpMpqnpuBOFcou2+Tm5u6cAj8NBqyuXxzKuW+F/2fTMUTLMa6/
         H/+wkWexpTlVgVMpZ4X11H6+RagVsEBwwBH5C5dv99E4vuOvPkxjQccHjIXQoU2vpF8p
         uFuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507180; x=1798111980;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=;
        b=qMx+iImh3S+N4niXcKAovK/UKtL+GOLj0dVPZwpZ4/P49nU+hKj7V3vn5uT8777lkn
         87U7O2iukzQsFEnuBXta/QZxbq783pauP6QMXKA8bd0btQo2aXzlZmnua6MXcm6swigV
         DxMUywGgvQiYrvMTzehWPrtZGtWl48FMLS0StagGc9DY6YQYjWypizrwfTTSNgrvuIOI
         n0Ml4B26PJXU2/98BLxGiBZtG3bj7aNiP5vMpg60XcKBeSpQfeQ/04mkriix4Sj9DZh5
         +JGxP7LaK7oZ9gCVRYhWcaTD+BhnR8fw93CVXKPn2ZuexbAmLIfFToVxuk/UYhwiE8Eo
         kvRw==
X-Forwarded-Encrypted: i=1; AL+hErFXDfimNL/vSMdNebhHOdh8mGd51YgorZId6CYI1lpvWYoxXK2HwMObrWBA1J/aCXxn/fQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uHFzdMhdyB+sEFMd0Jv81I1QUC+qoPReBY77zyyWKKoPNf726In
	8DIPCn7B9OhP3UsEZTxv22PZX9okwyyznNkE+e/uWr1SlhNJouzT4cd0sSlgDjIUgLE=
X-Gm-Gg: AZFdTZc1/diYvGCYhKIT0QkNVZDonJrco9IrjOZ9nD3mDSMezoQJp5HDwZOldoPF9qc
	ahnjNTIPPxVCxSiTxs9UdEY2ntMnK2Nxy51M5b2IKmHur1Ldk2Hr+AyR3HUW7WKnSb4M03Bm6O8
	eXdYay3UBqBCrM5efd1DYvcqejF0TclFsCLO/SEJ7MqGLypwDJoyEAtxZdlxP31E7BmRWloz2yj
	y9hyiY2ylalCaONdyNWI0DlBM9laTlYZg2eRviYHC4KuYmJpDKpzQR22/kDYtFy97A2CkyGrm1D
	e3+riAZspCQdcz1E/8UrypR68ks21aWG4IoWVKiWTftbOyYuJU5iX9X+mtgM39v58YSDz9TKOUJ
	WaQxeasE6LTwTP5xDTa3ftMp0jL0nZV7ZoA6iK285t1jsRA2KBgok5cfgX3q1SDjvNKUdb5szIP
	BTQvkOPggQvldOQjxYzh+sNg2ZTRRoBCTUNd5lxzWOZmvYefvgfyJph96gSfDWrpeZxarcHe7IZ
	FdQt0zsTsntI139PtfDjW8dM5P22v37ELRMWS6gB0ew1Ekwynpk7VRp9qEsyrpYX5wm0hL66DVL
	RHopa1ouySthSM3u2ezg/3ZjvzajKv8dPqxjCgKdNIdL4t42uzBR78QQgZM+PnFYwtgzMh0eIS3
	GnQ==
X-Received: by 2002:adf:e197:0:b0:4e9:c425:3c9f with SMTP id ffacd0b85a97d-4ec20baf48cmr2722186f8f.57.1797507178866;
        Thu, 17 Dec 2026 03:32:58 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm13389489f8f.4.2026.12.17.03.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:32:58 -0800 (PST)
Message-ID: <d977902083e66f2c33960e7ae6f8b7f7767c7992.camel@linaro.org>
Subject: Re: [PATCH 02/11] dt-bindings: iio: adc: add samsung,s2mpg10-meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Conor Dooley <conor@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=
 <nuno.sa@analog.com>, Andy Shevchenko	 <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin	 <peter.griffin@linaro.org>, Tudor
 Ambarus <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Vincent
 Guittot <vincent.guittot@linaro.org>
Date: Thu, 17 Dec 2026 11:33:37 +0000
In-Reply-To: <20261215-bring-brisket-683fb5f88e6b@spud>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
	 <20261215-s2mpg1x-odpm-v1-2-4e28d6b77caf@linaro.org>
	 <20261215-bring-brisket-683fb5f88e6b@spud>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Conor,

Thanks for your review.

On Tue, 2026-12-15 at 19:11 +0000, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 03:44:12PM +0000, Andr=C3=A9 Draszik wrote:
> > The Samsung S2MPG10 and S2MPG11 PMICs contain a power meter that
> > measures current and power using a multiplexed 12-bit ADC. Its inputs
> > are the outputs of the PMIC's buck converters and LDOs, and three
> > external rails per PMIC, each sensed across a shunt resistor. The power
> > meter also measures the voltage on the VSEN_P pin of each external rail
> > and the battery voltage. Up to eight inputs can be measured at a time.
> >=20
> > Add a binding and specifier header for the power meter covering optiona=
l
> > channel labels, shunt resistors on external sense inputs, and consumer
> > references. All outputs of the PMIC's regulators can be measured
> > without further description. A channel node gives an internal rail a
> > label, or describes an external rail's label and the value of its
> > shunt resistor. Consumers refer to a measurement of an input using two
> > cells.
> >=20
>=20
> Please note in your commit message why a fallback compatible is not
> suitable, or use one.

Done in v2:

    samsung,s2mpg11-meter does not use samsung,s2mpg10-meter as a fallback
    compatible because S2MPG11 has a shifted meter register map (an extra
    control register shifts BUCKEN, MUXSEL and LPF registers, and moves
    LPF_MODE from CTRL4 to CTRL5), a different set of internal regulators
    with different current and power scales, and lacks S2MPG10's DSM offset
    trim registers.

Cheers,
A.

> > diff --git a/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-=
meter.yaml
> > b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml
> > new file mode 100644
> > index 000000000000..9533915acd57
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.y=
aml
> > [...]
> > +=C2=A0=C2=A0=C2=A0 properties:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 reg:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 description: |
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 The regulator m=
eter input (S2MPG10_METER_BUCK* / S2MPG10_METER_LDO*):
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 4 .=
. 13=C2=A0 - buck1m .. buck10m (S2MPG10), buck1s .. buck10s (S2MPG11)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 14 =
.. 16 - buckd, bucka, buckboost (S2MPG11 only)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 17 =
.. 31 - ldo1m .. ldo15m (S2MPG10), ldo1s .. ldo15s (S2MPG11)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 32 =
.. 47 - ldo16m .. ldo31m (S2MPG10 only)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 minimum: 4
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 maximum: 47
>=20
> I think this should be presented in hex, to match the node address.
> Otherwise this is going to be a massive source of confusion I think.

Makes sense. I've changed this as well as the defines to hex for v2

Cheers,
Andre
