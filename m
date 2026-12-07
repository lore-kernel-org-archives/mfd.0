Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668928;
	b=EehNRu555kwmfPt6MLIOMgATPkuxbxNlKQ8WR7n25gXgDiux+N/FeRpRuPy2S6ZFs+WL
	 avtbh2KryT/V0CtQPl3dPeaGZF9bBbxoWspbQ1S0VhGKTeyxXQ4LCCoig1E88eJOknzac
	 LgUEi8n2ik5NOcUakKoK6blEmqm9ddpjvT0JuMYwte7Qpz685oP1hcIUweWMbrDWZhBwY
	 C4H0PLP+jy/g0+qJJ1tsFejMMhq6pJo5+5Oqb7fXUi3ftDLugkNaq+OOPHDxDXguZurcF
	 FU8hjXwkmG4YnwTAovUuxYryN0XdQvMqdYqLeI8/hXdznhDdoqVqxj1Ba5p6LYlx+mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=LnaEadTqV3KQTI6aM0nevvacPDe3Z0GFV2JsXpfC8Gs=;
	b=dCD53lVcysU/agY71m28JoIHxbVAr3r4lqFcCOcBvTPMhXffSLE/Cy9/AKh+BV7X4s/w
	 c6DgkfRPnbeB158ndIPnva9Ia7ivu3No5M3n7z3pirnV4AJ5d02twEWOqwfLl/0hnV4PR
	 ASwf/OfROEM9rQvu+fQG9XSVYr1lUskXthsASa3Pp9zu2l5/LnZq8ZkmKfLlsT3FV1QqM
	 mnHuY2YHeWzOJoZdtXSOkc9TFaRMqKJp/Xe2Zlr4T/cU3WHCa7en6RSB1Ze4T/w648zCt
	 BhmBUx/qpOr2LkCnUquDsa43JriZWbCpgxWCZMIp8JeDHDyi95w8xBYKvhL/bNhDELg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A4TQyq4Z;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C47D606A32D
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 18:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C47D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A4TQyq4Z
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so23266605e9.0
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 10:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668927; x=1797273727; darn=lists.linux.dev;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LnaEadTqV3KQTI6aM0nevvacPDe3Z0GFV2JsXpfC8Gs=;
        b=A4TQyq4Z3pqto0stk0XA/QeTCxAcXJmdISEgK1gq/6TZFCZXMi2IAci6zGcriDrsk2
         /TAkhHTFCgLWjL80dXOS4lKYghXpZT7EVcVI3TjlLjaNbwjvxYKA5++poOBrQ1mpf0Jo
         ZF1+7QuzxvZpHzo4uYO++PMpMMaFur6c0LtsMzeYK9WyyzluKKkZ9rFoUUA8Jc7onzTz
         6AdSsKxQn/mDmgow1OjbqmK9pNHuxcKmqfXEArx9KXWZhUIDf+kpAHP7NLpvySdLCRoC
         yasAppfZIPGYJw+QvxrBJpIk/HRrescXxoZKVZN3yG2jFSkZlYM2olyaIjXdXuP0HrS+
         O+Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668927; x=1797273727;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LnaEadTqV3KQTI6aM0nevvacPDe3Z0GFV2JsXpfC8Gs=;
        b=uzqo9rq+i2GAiHUutkgmvDMtfVTaVvhMMxFZKTAivKnlFPTGg5Kj5RQTIJ/ccPHyr7
         aWUaqSO9cPUDhjL9K7Uk4N4TMu5ojW8l/f4pCjjPqEdf0lWGHaM2pyQdLL1X7DGnOjP8
         acmjySWsR5vsJwvzrTsTLxzuW1LaXZ36SXUzRBzBY0V+N4SpewcxDNr7L14/2cuYe55Y
         i758bezu/hVAnufB0ZE8mtt/mYYOFyeB6cqocciQZiZghLlngI0Wltq0E5bb/sb5nFjI
         N7TvixeW1WqAOYlR2ZznzpA7KJ9oIIY4obI/vNg9QqhPaTizoR/oQllqe5LCsXs11Q0u
         uq3A==
X-Forwarded-Encrypted: i=1; AL+hErHx2GWrp0AfclZbdeTwCgmWNppwyy3xbV75Y11wPIaghoI80eWtN4dgC4h6o2/Li5tLM+g=@lists.linux.dev
X-Gm-Message-State: APuU4Z8BQOgotwg88VNF3kjp63OEMnN+0e05c5e1hSOcvuCMWzMUYZR8
	ZJXym86NPwCk8KrD6gr8R2+jUsNTQZKSFGqHNE7r+dLKb8C7wUrEHTgA
X-Gm-Gg: AZFdTZeCBehNzbtljklpq9LWktJpWkz0RSvA/RGNpnUZXUGZ7g83iI7G/W4qACiCD+i
	whyAR93MKrCaWY3KnYrDWM0F2lafOQHHNIVJCcN7t+3mur9H7wfwqQ7MhdYKCfkeWOOLTbXrdIO
	jYQkb1Be9ZB8bvckrll0Eite9IXuPJ8tN/FbtQdBuhKed7DqXoP18gCJ897lWeelAdLc08je3aD
	7vMiMyV39BWOnh2EFP/t03kynadzlkE7Dy4rhfMMmhnD8mnbsAX7ARdXppJMC3h4Y94UVRaSUu0
	/ua5unQVGmdPzx89mrQptWO+UuTtOuzSAPYMi4mOELarjCHX58T1/vmqgX0Zs1gh4ZrHdygZxUs
	zRb4WD4LbCEo/mc8txXZz1UY7ptWphDugQHlgaEAeOneh5Msux0unpH9K3kZq25bOWrDpsi657I
	dWLDIRDVhLCUZrPa69YZtVG4QPBcnVe05tMKqaAdglxa8tBP/qvNBk8ezs/GLJtAsW+3NMz4dq4
	+Wmuq2X2bzckyDV+YOHQAAQmhsCQaPYQCSD0xQTeX2EumEUB7uAigfB/zf/mIrqvdwF7+vLW7K+
	fxq9LGbKgWafwHftEyNnCg2y6knrWNrVpGNOIt+D
X-Received: by 2002:a05:600d:82f2:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bbeb8ae149mr226363705e9.20.1796668926470;
        Mon, 07 Dec 2026 10:42:06 -0800 (PST)
Received: from strix.localnet ([197.250.49.105])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06ba19desm6470625e9.3.2026.12.07.10.42.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:42:05 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Ulf Hansson <ulfh@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>,
 Navid Ghahremani <ghahramani.navid@gmail.com>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 mfd@lists.linux.dev, linux-pm@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Date: Mon, 07 Dec 2026 21:41:11 +0300
Message-ID: <nsvnPEOCQFCLVklhhR9zXQ@gmail.com>
In-Reply-To: <20261202171205.GB98551@kernel.org>
References:
 <20261120-zx29usb-v1-0-b0433258e51b@gmail.com>
 <20261120-zx29usb-v1-2-b0433258e51b@gmail.com>
 <20261202171205.GB98551@kernel.org>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartYX-tyRuTRlegKAGqzU_ElQ";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartYX-tyRuTRlegKAGqzU_ElQ
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Lee Jones <lee@kernel.org>
Subject: Re: [PATCH 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Date: Mon, 07 Dec 2026 21:41:11 +0300
Message-ID: <nsvnPEOCQFCLVklhhR9zXQ@gmail.com>
In-Reply-To: <20261202171205.GB98551@kernel.org>
MIME-Version: 1.0

Am Mittwoch, 2. Dezember 2026, 20:12:05 Ostafrikanische Zeit schrieb Lee 
Jones:

> > +static const struct mfd_cell zx297520v3_socsys_cells[] = {
> > +	MFD_CELL_NAME("zx297520v3-socsys-reset"),
> > +	MFD_CELL_NAME("zx297520v3-socsys-power"),
> > +};
> 
> Where are the drivers for these?

The power driver is in the next patch ("pmdomain: zte: Add a zx297520v3 power 
domain driver"). I'll mention it in the patch notes in v2.

The reset part isn't there yet, I plan to submit it in a patchset that adds 
support for the Ethernet controller. I can do one of three things:

1) Simply mention this fact in the patch notes
2) Remove it here, at the cost of an extra patch for adding the line in the 
Ethernet patchset, spread across kernel subtrees
3) Send the reset driver in this patchset - although that will just move the 
unused-for-now code from one place to the other

Please advise what you prefer.

Cheers,
Stefan

--nextPartYX-tyRuTRlegKAGqzU_ElQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsW/ccbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJED0TvMhUTxoi4XYP+gNN14OUt31laHh760l/
BQtzWKJNyp10jEQJeiFqnD5czNXC2VKeACDHhF1tGCeDkw/+mc4IdPrYsgmHDxUZ
ZGN2RlOuilRnvVocbG1I5riQCQckHDL5MeiSaLmrhsy/ZUO6kZH9WTxCgMB1ZjWT
/9kvT/R6HTOX9oxihqemccLzATqTjBNQT/oeia4QzkfMuwH2merl5Nzod+l8CACq
bp3ZYaB+kFUx3RCxON1WhghOjlPKzrHJDHsTC+n3LNDBpSNJNepWJLqRKH3HOUGH
wGQ9+G35jERYQB4WkickPKnzUA0YzoO632c64I2dl9+krqlhZ8Eh3nbJRhDTW+NN
UfMikWpXcq2h+HCPjxiKHIvxe65/ew1LhaO80HjpyWMrndyuaVr1OyxtNMcKbmGN
ujNdnWsBPbPjAxT4rXpf2VDilMjzy7s5xAix8140uEu5TcYfhrdMSnUS8H8BDWKz
hm84sWs1oS6fxRk0PwGrFLihadUijLQU7v1P4mZePy/kWhJQRldmNaKdRoRgCHjK
k0Xwk2O8cBEc5e93FnuJJO0hqz/yLCVU74MrwAixMwT8bK//FAwTApbRUwjWtSl1
c4Ic2LZWJQsk/ahYW/uL7irG+wAfm1nzEMmdn+7W1ggmvFvtPiagbEyX+DJrA6Fz
lc26PwsA9ijMCqtCGxN2WPdH
=QlQp
-----END PGP SIGNATURE-----

--nextPartYX-tyRuTRlegKAGqzU_ElQ--



