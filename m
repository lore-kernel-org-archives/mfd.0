Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965931;
	b=uZQ3tz6bf3ZcuGM775caukN+Sd9TXGDZFRu94bGCflIxzSkfU5fyfLAEuR0XujSqB8vD
	 JJTiHkkEs7ADuOkGTv2wdLA0/F4VHoxmDwzv6oqtBmEL1GdPULKv4mrkFTnv8Vw7WnOlz
	 oKLkqB92sk173AzQG2PTWcDVrfu2Y3F96NzlOhyQhMIB+NeO+CPtvsb9dydSnox/SUYkM
	 hdPvwzSv6GBO4MptpbsNrTo9qvF9kg170BvUtZiLdFFwfr9Pz430vTgLtbEBdOG943EeJ
	 jkTjBt50eZaV9fqsjxRfk8e49yt5BbAk9hOD4w6fm+LUCS91ToEUJeAfE/MhD+r0PTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=cn2i/VWAQyKzs8AbKAykUBc27Iwbix7hlD2F18W8nCA=;
	b=pKrRYYdoJ5/FA45aOlGgsUOrkVGWJJyLVcG5fq4QXAtzbyqVFjR5WJIswIvI8ebY1OXf
	 zV2aHjnJqZUHu3t8YElafQKOtlTlU7QxZ5kUecdDAQE9Tj/mgjhbDih7e+qYn7RXcJURK
	 6QydWk34CZuu+iX8XUnr8o8dkCEAtfycU2pZt31g53tcCkizBJiOYV0jgBe1C4CKQ0vzJ
	 gG4kfxTFVoZwDVGawb343wem3J+KOUZ+r1TydYiNQnO6dy6Q+Xr1XgkmOCvEyWYA5RwjY
	 CZ85JiU5fby/Pnz6bUOhkLP3rzRbjmofPovIVwdaNQBE69NZhJsi2WmLo37bQjOBL6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNAVLpwv;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC3D606A334
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 18:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC3D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNAVLpwv
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a3c08d6928so1333339c88.0
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 10:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965930; x=1798570730; darn=lists.linux.dev;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cn2i/VWAQyKzs8AbKAykUBc27Iwbix7hlD2F18W8nCA=;
        b=KNAVLpwvThGfl8g9YmFD7Ag9wn2bliUV2o9j7HCPkMTcEfLv4O68eMQxvjR4XSGJAU
         YEboA7KTPR8hEHdCwhScMqWQFOo+X3bMZJxiUB+t42wk04BaW5zc6WTG57mYqdFjItMl
         plYt5b00Rkm6SRW+YojafhRfJyIASmhKYoVnRi/iueBZUMknfhNsLQ16DMvnvYDSx5YR
         9jEA5zUj6KdZm6/5zLJjrvw91CvHxBo4RCaja15Ujx5yWZm9THxtL9tf+atBKaNTEQiO
         4y1QunIhRNoKA1/w/YFSc1F/RW5TvvYl/f5u1cNkAf7U8KhHobFeKtEQiK7zKgeRL3cw
         BezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965930; x=1798570730;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cn2i/VWAQyKzs8AbKAykUBc27Iwbix7hlD2F18W8nCA=;
        b=Oa3FVRZtd/NUdnUHIP9gTZzvuQHlWR3cTuaGL3YvKI4azCgwXG5cecSX6Yu38IMaJG
         4nc4g4A5V9fPX0SdYDQvz0XF0oPtVlglk2QasnvvgSvOAPzEkJVFvd+ZP6t529evmyd7
         3tFgwUL++O1Fxm3g+Xyt45WVZ+pCMAvRDItIKMdt+4YBIQ8cc6ra/beRClDXp/mQF/oc
         oysJH2LHOTOcNZ2gN8xSHsTZ17xMeAjKds7pvKKX/ZkFrL8bGKjJZbGHJZCEjJYXfGyh
         gZpfGHjfvMHPe/mGrpIVS9pt27T0GiE0+KTFjWZtQhxnQYWHJYegU717FBcLIOEHcYkR
         kmNQ==
X-Forwarded-Encrypted: i=1; AL+hErFFSVWTqhJoxZnu3CsHUr9izpmafawxvqHwz6xPl5MD8+vC2p+gne1bZTUndk7hx4J4lB8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHw2/teENByWgbcyZB56DKI93GQGORB9iyQcAqPzLH/NXxZpa/y
	KoFMOYLSQC7KMVBjXPyNjvNeLAZaVTUQL9t5g2BIU0zpsvxyAR/H1J87
X-Gm-Gg: AZFdTZeiVPh0f6YA4Qmw4A9LBHQMIlHMARtPVlbQKaxxlJ8k0N7Nk+Ckk7BCFd7ihWT
	OuUoi9BqiW0CCEmDpDUeHMgMrNpdEFp8dRZqBJh17Agh89kURbM+PoiEfqX98twbuYennRdV0F2
	P0RJ6YcTgPn1n8c2G4bVaHS8wpffc83mvd4i3FDFODUoyT1ZIKThOL8FaZSyRqCxAkqzMex7g06
	t1tuYeKO1dQRGklO2+tlYXg+ROCVQRmmNK/omoHRhwPhVlHoaOkC+mjs3C1yeZWIanubbIlK5I/
	knippirAn4uiTV5a5nOSA39li4X94Fj86E9S6VzqdqZ5vQMicHkbuVkrFhjC4vE3BqYfDY5Cebr
	tqnoRY+IKVbbyJSozjvtDqpYG+TDEXH3PvLvorrQkFou182Tm8ifPMRVyRNoOaHvJtH68yrvRYU
	dBQ2orpQj0pTXC5PF/0/IqKLPq+fBDv0gQ4bbWFN8RKVH85WTIRfpkwW2sv1bv5+PF9kg4rg+P3
	7+WtFRXSMHOP110aLAWoey66rNiAH7aM7vz31FvTBbg1mE+7nIiSb6EzAruSAsbXN7mLB4nFkTR
	axLceiHBDlj9yIXRQDJz9wyRXlS/EwWMn7V8cDQB9nqr2UZSZNAaMX5WarzMoKppGBAxr1LdWxc
	hJgLIFKf+
X-Received: by 2002:a05:701b:4518:10b0:1b7:7922:68b8 with SMTP id a92af1059eb24-1c9b5de42edmr2688560c88.5.1797965930042;
        Tue, 22 Dec 2026 10:58:50 -0800 (PST)
Received: from silicon.doe.home ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33892034c88.9.2026.12.22.10.58.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:58:49 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com,
 lee@kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject:
 Re: [PATCH v2 3/6] pmdomain: zte: Add a zx297520v3 power domain driver
Date: Tue, 22 Dec 2026 21:58:34 +0300
Message-ID: <IN3scuC5RH2QPvucIgh6UQ@gmail.com>
In-Reply-To: <sashiko-outbox-283386@kernel.org>
References:
 <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-3-24b72874c3e5@gmail.com>
 <sashiko-outbox-283386@kernel.org>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartZU39k-pNRc-TbPaq6fIheQ";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartZU39k-pNRc-TbPaq6fIheQ
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Subject:
 Re: [PATCH v2 3/6] pmdomain: zte: Add a zx297520v3 power domain driver
Date: Tue, 22 Dec 2026 21:58:34 +0300
Message-ID: <IN3scuC5RH2QPvucIgh6UQ@gmail.com>
In-Reply-To: <sashiko-outbox-283386@kernel.org>
MIME-Version: 1.0

Am Dienstag, 22. Dezember 2026, 01:11:02 Ostafrikanische Zeit schrieb sashiko-
bot@kernel.org:

> [Severity: Low]
> Is the dev field in struct zx29_pm_domain needed?  zx29_pd_probe() assigns
> it, but nothing reads it because zx29_pd_on() and zx29_pd_off() log through
> &domain->dev instead.

Ack, I forgot to remove that when I removed the custom devlink

> [Severity: High]
> Can unbinding the driver or unloading the module while a consumer is
> attached cause a use-after-free on zx29_pd?

As mentioned in the patch node, this is a known problem pending a fix in the 
mfd core.

If I temporarily let this pmdomain driver bind to the zte,zx297520v3-socsys 
compatible directly until the Ethernet-related reset driver is added, the 
issue goes away for now. It will come back again when I add a reset driver (or 
anything else in the grab bag of registers that socsys is).

> [Severity: Medium]
> Can registering the provider on dev->parent->of_node without
> GENPD_FLAG_NO_STAY_ON leave genpd->stay_on permanently true?
> 
> When this driver loads as a module after zx297520v3_crm has bound to socsys,
> socsys had no sync_state callback at probe time, so state_synced was never
> created and sync_state was never queued.  of_genpd_add_provider_onecell()
> only writes dev->driver->sync_state via dev_set_drv_sync_state().
> 
> If the domain was powered on at probe time and no consumer of socsys probes
> afterward, of_genpd_sync_state() never runs and genpd_power_off() keeps
> returning early because genpd->stay_on stays true.  The same happens after a
> child unbind and rebind once socsys has already synced state.
> 
> In addition, dev_set_drv_sync_state() performs an unlocked write to
> zx297520v3_crm.driver.sync_state, which is shared across sibling CRM
> instances.  Setting GENPD_FLAG_NO_STAY_ON or handling sync_state in the
> parent MFD driver would avoid sticking stay_on.
To be honest I don't fully understand what Sashiko is saying here. It seems 
that with some probe orders, power domains will remain enabled even if no 
consumer gets activated.

The GENPD_FLAG_NO_STAY_ON description doesn't sound like I want the flag, 
although I can't think of anything that would break either.

--nextPartZU39k-pNRc-TbPaq6fIheQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsqyFobFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMywyAAoJED0TvMhUTxoi/jIQAI94JDlgGmpvqTa6FR/w
pjfSJ8yO+IC7AZF34ZN3L8PxigGHbOLz0dNTLUPk7ryBeNiC8awBcPY7StEL+QQk
ND2Yxw/DjAnhk0Uix1fLg1sDro8mhIsSAvC0zUT47e0xRsy+AiDUIIvyAE8FJEF9
Fv6rWaavEYSi3JuZdC44ZZUrWaw8xGo1DVdV4hknYV16Mo5EpfZC0SeKxERmzQ6I
cRIUqOzIOznsaCyxokfq+sL8IODW9ImyDEedYVQaDpeAi1+PIzPo2Uao4SmOipmp
aoT7j5Y+t3iXW75PUHh10DViRdHvYft9mWHSgypNY1Swe1EBY/9V3W6B810Mu82r
CDpHOhK3zUdqqQg6Xc/2+bfG3cHpuR19Lf95GF0OxqrknDWpxyQqNvWeER4g9ISt
ykFvVCL0k87CoscAB/Kk9k+rAN5ESax3vg14kyEjoyk60wFtKKr5EegELOJXwAbR
y2o9boX2d7UxX7a3vAFWLGXrnMcXY9jtxURBkB7B39Imcij/5oMGZ65tOSFx1ayF
LB5A4SFHYhLUd2IsI0HC3Yz7Hu9l764XZ8+RiVlR/TKz20X4TXfi/F8lSWbK2JSa
hABGVsQOUtVSsI9UhUUDCUa3hOUIdr9wM8JBRnDopiPr5RFLpPnm/eN8ItGKNKWt
JnOPZ3mMYN6oLI59ANv8ytHk
=0dMM
-----END PGP SIGNATURE-----

--nextPartZU39k-pNRc-TbPaq6fIheQ--



