Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797964851;
	b=3YOOOa6a1tFotcZ7VgAHe+V9owmb7WRbwdCwAwnCoZ0nboJVUorr5797J3Pu/RftfovC
	 8KwftL2DLMdeFBjcYoAvpA6OIZjzRnRISbxxDdCH/7WMQhJuVIuUAfBeSEp3WosxhTDee
	 w+R/PLLhbY1PKA9tXKEkMj7eKvKUbw39crD34lgfZPTXPJtKP1bL7s0nR493Try5b3QJu
	 NQF1+Uo5sofqz0SvefW9VG1/sh+Y7bs+x/kB76yYGYW78E4ntaI9n+hCdZBabIOTFihBk
	 R+1nib2mkErHV8mObKqTaE+VRp1OR8sV9isO8typJUHJOniHgFVoLtTim5Ubx4o8KlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=nWoDlwO6L50nTNrcOLg2Nb2LTcb7Rvoc8onfcaGZgTY=;
	b=VdUX0fh5Yj+T7o257Y2mf9cY0DI9GOToSit/hIoXFL0dQmmk/9Jb4XLl6eybFaN9LuWL
	 Td6+hg33JehwhGO7CJmFOpsMrgKaExQd/dZVSaoKeX7B5fpjCVJaUoIuV8w6bUoDT2mMM
	 2u82ZTmGoPlU56DA0T+fHTLs+4NMUOU43CR8o9aiiiyJkmbzY+vJOuY0T/uKwseMr6l4X
	 1TRBfzZW4ddk8liXAj1WDtv07aOat6kgSVGPmDn/ycaEm5iHlfJ6iQLz2X/6UVYUoYOT5
	 UnAi1oNh3w8JQl9iKv/WPRvjyV8t12A0FN5SbCqyY4LMdYpYnd+JyC/wuVaHO7u02sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04Cwlzs+;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F81606A31A
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 18:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04Cwlzs+
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso634826a12.0
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 10:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797964851; x=1798569651; darn=lists.linux.dev;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nWoDlwO6L50nTNrcOLg2Nb2LTcb7Rvoc8onfcaGZgTY=;
        b=04Cwlzs+WWoLDMXIKKB68aCsB2Drg4a6iAIdEM2gYlFbpir7Y3QEaX0GJu5H/pC94t
         OQoEuvOHEjEKy0xRMU41pNmGA9FFlP0ojArGidrw9maFd96MGq0Q4snz9V09aV58bb+q
         xnJDjaWQziLr+5+x1eN7GUetRhBCvGG6HU2sI4/nz1354yX+c9eBh9zGNbxk8C8fFfgp
         yKVBaez2GtMx4G3dJhCsgx93YIfcKaiYnZPpoiNlfDQ0l62gB8sdoiLVCDBmF5eFLAef
         TP13qqbp51qZNCOItkJUYjJzpUgyN0KfPx4wGOTWht7ZTAIgcsrrzWjIMCwLGmBAOVlI
         i/DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797964851; x=1798569651;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nWoDlwO6L50nTNrcOLg2Nb2LTcb7Rvoc8onfcaGZgTY=;
        b=nvC7T6ecR2AJioxUWjFNaLlm2AFAtQ2u8Ff5mCtkRfC19bi3sZ9L/MUJkOP0QdTEJj
         9cvrr3noQEWrJauNdPgovUa4TWin+J4eJQRfPNGDAWjhdyyKW84erRtGOeHyUhNqZIOh
         7Oy3lKD09AqOqzFKFaNUdidZ7JekQ0kmSS53JdWHTYinvokosqb/WEnvgfUUgDwKDGZ0
         2py9VeGYlMsCUAULpsmJdm6yUOXUmr8QHfTfvdTdU+gEK5e2Lqn5mmHiFh5kef37Dqwe
         5GM6GHYLr7319JQcVyJ3tXBcYBDaWiJogbY5vroX/X8NIJcrtcS2MMYlLSVBSbnTfmRY
         D5bw==
X-Forwarded-Encrypted: i=1; AL+hErEMDvtnby4njqGMParPH05UrksP8DeJjTBvSYaLuwmZwrlJqhp60a0Yvs3FVOa1J/zS8P0=@lists.linux.dev
X-Gm-Message-State: AB4q+uEZ0perPU5VYyVb3nta39eW/Mw8YmHqIRf4dYVGC6KdbDnCbhKw
	4cvKcdIcz4xQhHzlh4vJcGnBM+FDAHf6xEARZj+q8i/zhB1jHamC417A
X-Gm-Gg: AZFdTZdt72joQm/KC3zplGOd+qX5wRQi/qmcIl0l/uGTfihIrn2fgZ6dfzaG15xf27p
	g8/UolbVSj9lYFRpsPXTxB0YeKD/LU0t1z6yHAlc75uil3ciDHWkbgtT6Wuvp3QORK4MbhsBKSB
	XHJxuluLYxo1XTLa8mTNvCB5PDo3GOs33mexO8BFuwNiVpbjHJq/faomfIQDu7ViyZa6YNs1iop
	uoPUEIqrWt0SYzvuxrvrQCFh5c8OMvTE5gsn1hjUSsba6PL6iiF/TLNemzvB6Q0/tH1Hd4xaV6g
	Y/Mwg0Omps7vqnxIh+K3/TYfM6tZGGBu0QgzsUzP+e+ogQaE5/n/Uh5FIL+tfcXyFsTBo5yJtIv
	uyw1QW1iOLMba+dOwY/J6dNxUVkygPoWbn4UUqsZKMpIye4mGYdJ6GbG4j2rxQivadUN9qXtCYN
	xbnglQGpHfWFJnU9MoBZ2eBhf6jwOoh9d8JJ58nVUs2KTUxu0ThBuPgPsIInaxTSvF0YGQT1vQD
	EpTbw3LHD2joKzaLuvOgFsRwusi7/LspUiNx9a80qW7/FEUZlJZ0ekljrIK90TtgdzO5dkUnVat
	kogX2qKXLW1ALFM/vLM+RJ62vhgzIFi6r1QqIxz3OXWZgFWy6Vv5HcK1/f4db4Q=
X-Received: by 2002:a17:90b:524d:b0:3b9:b5cf:2ce0 with SMTP id 98e67ed59e1d1-3bbbb4c6805mr2553240a91.36.1797964850760;
        Tue, 22 Dec 2026 10:40:50 -0800 (PST)
Received: from silicon.doe.home ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm18050439a91.7.2026.12.22.10.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:40:50 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com,
 lee@kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Date: Tue, 22 Dec 2026 21:40:40 +0300
Message-ID: <WiwrFokmQWa2Qf9etqY5Bg@gmail.com>
In-Reply-To: <sashiko-outbox-283369@kernel.org>
References:
 <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-2-24b72874c3e5@gmail.com>
 <sashiko-outbox-283369@kernel.org>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartdY8De-C4RV6VyN3pHyOm9A";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartdY8De-C4RV6VyN3pHyOm9A
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Date: Tue, 22 Dec 2026 21:40:40 +0300
Message-ID: <WiwrFokmQWa2Qf9etqY5Bg@gmail.com>
In-Reply-To: <sashiko-outbox-283369@kernel.org>
MIME-Version: 1.0

Am Dienstag, 22. Dezember 2026, 00:57:04 Ostafrikanische Zeit schrieb sashiko-
bot@kernel.org:
> Since the zte,zx297520v3-socsys DT node is a flat syscon node, the power
> domain driver can bind to it directly for now and migrate to MFD without a
> DT ABI change once a second subsystem child driver is added.

I think this would work for me as long as switching to the MFD parent/child 
setup when I introduce the ethernet resets doesn't cause problems. I think the 
MFD and pmdomain changes will have to be properly synchronized, otherwise 
we'll have two drivers fighting over .compatible="zte,zx297520v3-socsys".
--nextPartdY8De-C4RV6VyN3pHyOm9A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsqxCgbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMywyAAoJED0TvMhUTxoiSFoQAKXzhIzTy89CCzyjjzFC
x404n3hs8B0m/U3Tsfe7n31rve4BQNP2sxe4ZGIz/skHGr1xtRbj4bBWnm/wkLc/
rKadPY1Ov33mDoi6DDnQJFJp330Yp+4AwvqD+fTn9E9n9Ps647ZBAYIQGB4BGZLc
RJYJtV8xupeCh6wgWRntjBG5yhywn7iVrE4Op6tU6x+wALpOsHv2QrpLMW1G39vG
zgEUFzaptsu5RDHjCAzAm8VYIfUySzBIR8FdgCxAy/go74igT9Nd5j5iRSJQpYwH
sYZHIY9AgrEl2Pyin8IV0bo97BTeTb3I01BaDNIdANokmb3VxylLuOXkNlbABxDC
YyC8d/mV3QKAnXC9oNVBL5hmKpns2J4ZWm6vKJsl66QUfw6WSrOyWtWN+hG0QzYW
mZG0sE8TYQpRBmVmjE93Odr05x1p0oSRKGNKDmW1pohlBHydL+SYELL++ign5Uh2
J137rx4YARBOCwkBIFmap3U820ElHq/YpwB0Scdsj3sPkktDKTIJUM1A6+Yr0ZcW
3PRdbDSCSehhRp8AhZuAAuxv7mtkHG0xfzAkUDMyvJXLQQThfsNbR3Es9mYD7PN1
eXkT2bzLAvaZ0xK8lXD4pNPmPxwzqi9947DqY/Vfiigs/a8Ci6WlKSYa9kX1DQj7
GpaaM9uk7A5p8718068X+YvU
=U2lJ
-----END PGP SIGNATURE-----

--nextPartdY8De-C4RV6VyN3pHyOm9A--



