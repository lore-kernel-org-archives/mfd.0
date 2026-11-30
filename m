Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038617;
	b=NILUYZm3aDagxWVsKmw9T7IGR3cLYjpiAvb1g3wI9BCh0e2sgc6gYlGoW4q1EsJdcmeF
	 l1onlhrAMgb1EzF36BvdOYpYw9wpOofIgdDB+H+EVJWNsZCRpSqpX1aaWBHZTg6NUYzP5
	 oGEQsqR/4CvGgGX17FenL28S/zVl94ZrME+lTq6qkh/cBKQNqkUERVdykFwKeKjOvyPu4
	 Kno40tK/csX29Uu9G1//ZH1a7iK7gDRrXS5aSN+uNbcM454y4VZlQd32TsoY4v6SKF4Ud
	 w+C8n/QIzQ7wdcGPzz7j7GOEYJtUZFkg9D2L4PJ/KwSCc0NZMICWnMkE/XDS5rIqhew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
	b=HXuszOkHIOw8OXRJ1eVa1ERLoto1gmsvn31raFjbMrG9xxc5mI49jsmflZ/792QzK5d0
	 +/3G3jTlLRvp2QYsG8+LAKvzhTXymPWWx/+QIuCuo77l4gASq0PRO3Hs9lCH/WJbz55eV
	 kwzOyxXo/Ba2yCsup1IAj7rUxvnnb4fijwIFlxhD7BC2CSeiC+bgq0nbfFkH0lhbt1oW2
	 1g0olJ84ccI76U39HFnqSFocCwYI73JA8c7tJTGTrM/G/KHNps5kezddpEGuxrR51/lQo
	 n1QmwHEGLQzihnxCNUS/k5fX2u8kzhg7D2+7K7XWfc/tVAPaj79mbRB8fh8+dJgs11A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=X2qyR3Tp;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5E8606A68E
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 11:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F5E8606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=X2qyR3Tp
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so105913315e9.3
        for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 03:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796038614; x=1796643414; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
        b=X2qyR3Tp6kX4ZU4P2NEteWtOaCNXp5HGcWmG5BVe3jcBvCgRiefYgPrJei/O0LQWLp
         x8Oj9fE/GAHcwN1VF01njAZ7GiMor6idDAMGAwIj6RFkB97BGRf18yc/g2lI+uo5eKnC
         VWUHx7lvgaraxmaQs0EwjfyclYxN73MgJ/krhU6+EJeNqW6FLBqwJ+7TjAcEJ/oM5fH2
         gJ+ImnH8efisHS5iCbJPwedXFpUYpZYbu63CgzE/WQb/bYj8puyTvk9B31XMc6C+e3Jx
         MclgXHOY5So9fe5tLF3SsjuXDUvVvGET2fl8QR+yUNOwGNeRdhvD8y50D+X/soY0/MxK
         hrpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038614; x=1796643414;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
        b=t0vNpYQgVoWBMGFAelNyuINIsPO6ngnEFmx3xWOx+IKqI7D+W8zreS4lofqtBa1XLd
         xZ0eSFWpJbQHpwFh+yw+tKYtSTfXjQlt5t0M+lmwvZwXLqp+iVDQMyLqOQFMGOVvilET
         T4vnYbqgB5yTCVJtqZSuX408NfUnPgK+zwipurTs1FoepIaM4ZoG8Oq7VWsdbQkJ2fA9
         zLOYI5T+/kElY5Tq2mve5zcPni+3jd6ky31jlCk8E1uv7EOf0/GPcdB40Vy1E3CFd14t
         U5WMniPoXwujOtWR+6FmyvKsoWiATsHZApt2KLnpGFzHiGQR5tfW0wnHzLGmJy72u7ch
         3qMQ==
X-Forwarded-Encrypted: i=1; AL+hErFWfVxOWMToOtckZX6Ksz6H+jILg+LnTloPOp2+pyiIxaDlqaMDNHHlCbZ/VF5xxJ+2Orc=@lists.linux.dev
X-Gm-Message-State: APuU4Z9h326HLSmiJV1+ioHR1iT03Ybp855pejxaJmEp4RXLt2pS/pB/
	Yf3zZYUUuogmz2ytGhB+PdrIdV4I1TzfyKdnNmJ+JLIml3B+c871y7NKABp6CWhOnkEAhwuieAz
	dePUjGy8=
X-Gm-Gg: AZFdTZfEXh+MozMeyDpbMPz4NPDltuRi/0Y0QEr2wBHEyr9An8+5wv+9W/vkiHPOJgZ
	hr6X+xQj7OMqTSey+rj2EkXqgOmHEAVj0MSmzEaQ63gOz5pf84VHgEsizP2joUnX4XAyN+4NUKf
	nkI3YlXWxzhyf4hW4hhcxCqaa5y1K5q0+9J8IebeXmewZ0IvGZWh97Eb9B+5EWQ3YMKzaCRY/ez
	ESzqehRb1Ztu/GZ1hAEdbndSSNb7KSpKSy1puEB25G0i9BA7/Q/TORrBEVx25uL79u1P0R/1oNB
	eaKyzYEiWnoE5jDxRYLNAyTt2tYob4nEr2cpPJx/Ldnl+tSRKDRVGcLvdj/p8OuQX9cfPUUGl6t
	LOYiFUOtrF68jrl318KL4Pa2bj7ifP5xzokVP9Y99JOhOq6DEyziJhVIzWIv7UpLKuT2lngaedA
	4YYnraAeeczUwaVrQnRYodcbAaZXcyliFqvKI4HDZrbEQMTJO8u2yMZrESU09vtTESUQ0cJb1Bx
	SJulA8+Ahlu0hUS2weTC43+ucovdPCIusOBEt/LC3Ov8wcqEUWEf3meioUXhcA9nyMTOLS61pcC
	IJtjKiXMIc5jld1Vci9/wuUmuTyKzIUvNlz+J5d45Gx88O1iminz8qwVWyO6ZemSKVEd9RL1NlY
	2l5xEbSRI0JNaJNU=
X-Received: by 2002:a05:600c:3113:b0:4bb:693e:4c8e with SMTP id 5b1f17b1804b1-4bb88816a53mr707595735e9.21.1796038613837;
        Mon, 30 Nov 2026 03:36:53 -0800 (PST)
Received: from localhost (p200300f65f125a08387e7f7fdd460e07.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:387e:7f7f:dd46:e07])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab65cb42absm63730491f8f.1.2026.11.30.03.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:36:53 -0800 (PST)
Date: Mon, 30 Nov 2026 12:36:51 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>
Cc: david@ixit.cz, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, 
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>, Casey Connolly <casey@connolly.tech>, 
	linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
Message-ID: <aw1fLOwUFsNHaanb@monoceros>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
 <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
 <bc888393-899a-4c26-9789-ab75d4dc2646@minlexx.ru>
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
	protocol="application/pgp-signature"; boundary="udh3pwhezvgxghlo"
Content-Disposition: inline
In-Reply-To: <bc888393-899a-4c26-9789-ab75d4dc2646@minlexx.ru>


--udh3pwhezvgxghlo
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
MIME-Version: 1.0

[dropped David Collins from Cc:, the email address doesn't exist]

Hello,

On Mon, Nov 30, 2026 at 01:36:27PM +0300, Alexey Minnekhanov wrote:
> On 11/30/26 03:13, David Heidelberg via B4 Relay wrote:
> > [.. 2136 lines quoted unmodified (I hope) ...]
>=20
> Tested-by: Alexey Minnekhanov <alexeymin@minlexx.ru> # on PM660

Please trim mails to a relevant part and don't make every reader scroll
several screens down just to notice your tested-by tag.

Thanks
Uwe

--udh3pwhezvgxghlo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNX9EACgkQj4D7WH0S
/k4hzQf9FhepQxtQmxB4UXyJ3iBVl3mdGVXKptvHjnwKETjSMblPGWAloQpdgi13
KrVQOOKLmM7jp9xzyQW6mdjO3L35ic4f4uDIJrCwNBkdaeg6w/JomcN7P+rOH0Re
1rdfYGYjLQNY1dYy/2MW+CHAIE+0hvY/1WvzRkKUTpQHhYtazp8ij3kQaz7E1vx4
imGkwvZCMdqlgAKYmM7rP1f4Bn5c+oU7c3E7XPApiH6/0AK8Au3PAq1XaEZ2Sta+
ZxRJzA9povvc5pg8lgMuRRXl7+89pOUuOQ3X4LzHDYS6B9EuWkWQcGfsmDZ76+ji
lT67C/zjNUHfKKgiwpF1UZy01oVYvw==
=+H60
-----END PGP SIGNATURE-----

--udh3pwhezvgxghlo--
