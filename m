Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364770;
	b=B4cV5YVQD5ekQqVgddSLwHAlHeWUDysG4EYed6mJ74ytzO/743cBd/UyBlZlytohf/XT
	 osPBkQhQ9h4J2qf27b5g6sSxq/oHHyeb/ITX6qaGa5Vr9CBUDMQd7Knj9jFPpMcFVWKiu
	 v2xvIjKy0+bhukxaUnwof775aHcAJRf9+RMYS8Oiyu0r6EzySRibhwXY64I6QsFR4x+rZ
	 NgapoznIWKJrKSmHRrxquggkG5I2fg4fiIsSGDIwfv7k6KuV51DQnu1F9iaqIIFMf5jLr
	 yEU1zBq0BYaUgXu0rIHkDGzddmjmJSumWHtIf4mJ9Z3+oW6Rpr3s/aJg6/hbF0tGwIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=fzLIyveoS9U6i8yEBQha8UGLth1VtkNZtwlNNSGezyo=;
	b=bU1MFPbItBbJ6AI9WIGfXKsIgN/Rk6riGKmWbLPkEArFQtYf4mcVPbEtpShcT04B5aBW
	 3dw0fEgP3qr7+/dSQZdQTAz0iJrxXhye3mpuPjr4aOhluhvhlefmImLTCyqbN2q/B3jTp
	 OWg0viwh/rZdYTtwHiUlpF3QMMtBmx8181mZAEbtmtiaQjEO+685eZ1Ts0s84UjjoDUEr
	 +4883tG2tCX8Ra5IKiKMMhCEFy1zT56SwOLsgzGr6Z6rXsq/u0erGN3htKT1ruboiXKL5
	 35W3lvNL2JMz5/vgZ+R/fHpPlWq2IAoW/kjvbWrxb/Ar4nA71qROkWfcjRsqDS/gf0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u3n8xJHL;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49881606A320
	for <mfd@lists.linux.dev>; Sun, 27 Dec 2026 09:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49881606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u3n8xJHL
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so40063275e9.1
        for <mfd@lists.linux.dev>; Sun, 27 Dec 2026 01:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798364767; x=1798969567; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fzLIyveoS9U6i8yEBQha8UGLth1VtkNZtwlNNSGezyo=;
        b=u3n8xJHL1+enAm3qvz/AgfC9Cq2zBtLewoJB45tZntAj6Ow4OK2s+mCNneCFUGA6k8
         /BwfvcuJ2c5JgPl6mJbGWkkO+KsU8J7Y2bjUAqeIzEcSflrnKhFyqwpbfZhrBJV7UsF+
         HltsyTFzMYskJzQVW/h+vD+dbjjv4dzQTovP6pxg+UeSiqMRLQf4T4nDvYPLlW00WrxP
         Bz1VjsUs/jc0cS4nsSl1f39kREFBHBxPM+mE9jENdkESgO0326Jdm2goXHRHzSado1WI
         WH+6HnK4RtAaTEcOUu6Pj0HzLIz7fU3Gq13k9xvwUruEjnb/fE7voNktd+EpZ7vQMG7o
         6tdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364767; x=1798969567;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fzLIyveoS9U6i8yEBQha8UGLth1VtkNZtwlNNSGezyo=;
        b=mOvg+0kegV1h+NTVcdUDVMC80/9JdvY+ljjlFHN/up/I2zSVdoGtnYrnoSKlLGj678
         Gs+aqB3nuJjEfvZb4Bxcj2heJNzUsXArHalAXE7Gef22WSKTtv8/AHE64NFpD1VJVGOh
         RXA7wZYe3OLDGPSAmB+WO4m5tuiXLsml3jl0gzuWIIWbIpbBrNLDPLFPmDFwqRzm2cRJ
         8DqwxFeDWZwj3Sz0r1BmOKjXQ2gWZ1cYhMCJfydAocGLVVu3nXML3yCRUB057+TgeJLA
         aBNyOR1TxTeMSSlR7WZcNjASs5NzsxOwO/g7oqRtxqnYhfGu6UBXI3JC1GlKATC0g/NZ
         pDzA==
X-Forwarded-Encrypted: i=1; AL+hErGj1QuGV5YYpF9Pr1hZk+vyNFSNTn32chEfDM9t/yQxTuXltUsxS8ITk7GLfGyol3GEIac=@lists.linux.dev
X-Gm-Message-State: AB4q+uHt2h6cCIxp9Vzh3XeH1u8UjlItAtHe/GS6G3bQcJ7AwsNuU0mA
	HttT23NmL9PFjob0jSIv9tpAOHHO5A3r/dbzspKuYXitucr/My8652/sogyibbLPbY8=
X-Gm-Gg: AZFdTZevtTb+ocn19pY0pOMH32muO3EFQjEw0vjVvJ2D7OFUMlDhtcozn4WtHvh0erb
	iYSPys/hBJJc4jUozs5y9RLG6whoBuyWCGy7vWKCwaJ+EM6s5QMx1M/ySIw6NwUwzQRxaUSe7Ab
	0Z+G6Gyp7aSn0BiS/UCU8LjNOq3mGj5KBxL0YAFtFq0r9aJqrJ1VhiQPIJIl0FL79ZObTVoptpR
	hdAO1fiFYv+UdDEVQUAFNFmtWnhrwQxV/H90Kyaq09fke3LBnhTkEKE74D9MlG7mbep/Wt29HKE
	lDyi8bRbxEAK3Fz25XNRsiNh+q/mNBl2xMZfAu3/dqRBRJeVgyufryliEbPhkvyWK2Q2fGy5r3A
	Ac8BbghM5a8rOBHfy4ouzdJBnS374AbuQ6O48ueVKVGo/HqlvUOvJCv7fuduKAvXLznt2giHruY
	uvhO0i/HJxAX3GLqHdpL81PgfMSwBGtpMyk6+nFRm4CYrZCRPY4OE6+81CR8kI6/6w9p/x2itGc
	bknHb2DJwA05eNoIOcuvH+u3G0l2SFjuy1lWi7VQGPLaCrwW442B47f73L5bkrJVMvr34pUmAu5
	rAnQHrhjrCiuV6qGtjpJ2PmEIff3AVZ6zoOk1nr5VjitTYRMnzZyIu4=
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr273173135e9.21.1798364767630;
        Sun, 27 Dec 2026 01:46:07 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm704189235e9.3.2026.12.27.01.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:46:07 -0800 (PST)
Message-ID: <a87ffbd9e82d98dccd24bf26961645829ec15846.camel@linaro.org>
Subject: Re: [PATCH v5 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: jiangtianyou189@gmail.com, broonie@kernel.org, krzk+dt@kernel.org, 
	lgirdwood@gmail.com, conor+dt@kernel.org, robh@kernel.org, lee@kernel.org
Cc: dsankouski@gmail.com, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Date: Sun, 27 Dec 2026 09:46:56 +0000
In-Reply-To: <20261226-regulator-s2mpb02-v5-3-85b0775f4213@gmail.com>
References: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
	 <20261226-regulator-s2mpb02-v5-3-85b0775f4213@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-26 at 11:49 +0000, Jiang Tianyou via B4 Relay wrote:
> From: Jiang Tianyou <jiangtianyou189@gmail.com>
>=20
> The S2MPB02 companion PMIC shares its I2C address between the
> regulators and a flash controller. Match it in the Samsung I2C
> transport and limit accesses to the common register range through
> LDO_DSCH3. As on S2MPS11 the revision register is at offset zero.
>=20
> Add a regmap_irq_chip for S2MPB02 in sec-irq.c so that, when
> interrupts is present in DT, all eight bits of INT1M (0x02) are
> masked at probe while future child drivers can consume the domain.
> Cover the documented IRLED_END source (bit 5) and group the seven
> undocumented bits under an explicit 8-bit _UNUSED mask matching the
> S2MPG10/S2MPG11 convention. INT1 (0x01) is clear-on-read in
> Samsung's vendor driver, so omit ack_base, set .init_ack_masked =3D true
> to perform an initial status read during probe, mark INT1 precious,
> and keep INT1M non-volatile under REGCACHE_FLAT_S so incidental reads
> do not clear pending status or trigger zero-initialized cache warnings.
> When interrupts is absent in DT, sec_irq_init() still returns NULL.
>=20
> Define the register offsets, regulator bitfield masks and regulator
> IDs shared with the regulator driver in
> include/linux/mfd/samsung/s2mpb02.h.
>=20
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
> =C2=A0drivers/mfd/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2 +-
> =C2=A0drivers/mfd/sec-common.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 8 +++++
> =C2=A0drivers/mfd/sec-i2c.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 32 ++++++++++++++++++
> =C2=A0drivers/mfd/sec-irq.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 20 ++++++++++++
> =C2=A0include/linux/mfd/samsung/core.h=C2=A0=C2=A0=C2=A0 |=C2=A0 1 +
> =C2=A0include/linux/mfd/samsung/irq.h=C2=A0=C2=A0=C2=A0=C2=A0 | 12 ++++++=
+
> =C2=A0include/linux/mfd/samsung/s2mpb02.h | 65 ++++++++++++++++++++++++++=
+++++++++++
> =C2=A07 files changed, 139 insertions(+), 1 deletion(-)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
