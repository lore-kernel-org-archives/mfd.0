Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797430863;
	b=qQ+BGx4VxSuNw4qJ5Y9EouvR1niWimx1Fw5duiPNESIoMhQIg/sDBl6++53zpseGHvme
	 NolPdDtubiQNbiK9ax4uoIltCx5Acno+MuaGy6ItJgGjm7+W/zVXlngKBmG52IjYhUFaw
	 lXgfItENjB3AfqdRDiSouL81ywtxUNA5Hfz06IhL+aSRFayu+AZhjPZYyLnvLaESASkAA
	 qaiD/AHFDFvpjxh308KwQpO3T7GsxDGi8m/7sracCmbGqpFnABUQHOd5hfjcqDrKo3TX3
	 zuwW2zXa/bJEXNK2gOWfbMltITOJmfvDkvyJzVw9QpFf3gyy/hkN+CkSc7EflziaKhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NX3ouiB1nYWArK301Jla0b3IymJmrL8S3KJ8XCYPYFE=;
	b=i8RwlR1S//BSVa5eil0EaNlsFXVxJVIqjRLExDpY2eh9f4i3Hsdzv7bHZyO6IL5q+9Hu
	 5yp4uw87cbzL99xOXBMRlo45KYp98XL4GdN7i5K8Tq6XFk6y9ladVvX7EPYpg5qXxjI9d
	 5Nqerr/QiOEirnynH9deRNBBBGhpkt5O0nhbCHL8kBaZEbR2Y1aCVdb8xdUH+WWGSeij5
	 b8nJ3qtPMzF1iMxf1xdEH8cOV4eFvJ8fvvbuZgD6EYVBVD9R/hg1FA5zceQSl92w5pGBw
	 wYeE58yx+V/iA9g4mgHN7o2FaUlhIEnco8U9PeTvnfwa/xjuFjogTdtXAAulpO3BdJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RPlS0quC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D051606A322
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 14:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D051606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RPlS0quC
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386d1859e1cso70678eec.0
        for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 06:21:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797430862; cv=none;
        d=google.com; s=arc-20260327;
        b=W9yJkTpM5ZhRxwNJ6sIGPZ1Tx1+Kj20azYPiWRxdNmvCd8swa0M7VROTgEGWraplCU
         Pfsq6dRkwq4/B2n677mx7svINxRnFfRY/QDtFRiG2eTjmpOSp7pMfwsIkI33kqBjGBA0
         Sc7GwKIkmNLhi6zPyyLMu9ec/Bm4PA89cgSiqIT+k03hXIrGLBvSEpKeuu9Yu8VLSSb7
         D0CwthCUGZpOaiIfhYO4Qek/NNfRRxgkaXUZY9sMK1XXTg+LDKWMRXKBBzmjL3QggFBR
         yxdlxTE1kJ73pV8IAFu7mMDzI2mfcVyGG3s5JhuxAOONbPbhKX4+OO8U9uOeqU11Shnx
         OsPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NX3ouiB1nYWArK301Jla0b3IymJmrL8S3KJ8XCYPYFE=;
        fh=vTuDPnNrJ7EddMnWiLwXE9uDvaeg0exKGY9dNl/bvn4=;
        b=e3f3IsJpWXzlLEdpvLQuJgbvQeKjMfMzaxx15qSiyCv4anOgiXQWDqy72vT2EDH9bC
         G6wPph01uZJQufYBVikHx5iqdi7UHpDqwTmLxBV364rLFU42Trhi2owAj9X18676EkP0
         GFqsiY6ddP6HuzHhr1OhPjh1mxKe2QJQ4yS36zpuaH13bGIr7z7w6f4eI213YmgoiAox
         o0CoFbJWbCc8tblb82yjgsGcmwRi0tqM/Tx8B1dOhxCc8Y/FIyLaXiPsuv5jphVgUJom
         BNHr/w06tu9guBTSlQUmECIZsz/ZzEkStYhqrtwWTkO+999TsLbkxJ+g48rU9OCmjrNp
         +wnw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430862; x=1798035662; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NX3ouiB1nYWArK301Jla0b3IymJmrL8S3KJ8XCYPYFE=;
        b=RPlS0quC3wNt4TMf9597qg0nK7wMgTzRya5hH/u2sqzr9W/v+IMwgZB9NB/A0MzIle
         GjJcoVtl+wTXlDVw3vEqKVpGwiopU2sg9MPPlmqztY2jKZDThrP37TvIiGkU/wSMJRD5
         K73Lhvw9SNvQ+wP9G1NLU8Sb/F/MA0jowxZl01YwHRBIVKxgMHDVmVpPRKwfZ0C+ApYC
         K1JBN6TSurwPKAG/EYDPlvdKfd6/yy9oQVVBSKvTMe2407qB+lVXWLELnBe5B9cmMfX+
         sopmuuNluomia911PILjsRI6DwxC422u9bwbdRdCQYIvnaheQnsLCBw0zVj1Wxvxekzb
         rLVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430862; x=1798035662;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NX3ouiB1nYWArK301Jla0b3IymJmrL8S3KJ8XCYPYFE=;
        b=i2DVWTjSjugdaY3JFjea+kj9EW0GBREt6vbxKzCqksJZIXi6lzvIBgOwWEoISIvAtH
         LSKQELz0hWvMBOtMRcz+Lkpf8Iso+qLZck4Wtec7Q+Xu1vRFsGrGYyRmH0jWgJPLPc6b
         3xh/YsI0RuXh9026mbAfhJBK3M+R+qACcZISjxgh5hSts7Qwv1jKs6Rey58uxB24vfnK
         iUVEcCmmR2W8UgR70fYYe90RvlH6DskrlOXlXTuioJVyJZSD1mjT4qr/IRt8K87W2qBc
         xx2i9iQ3wPvwGq7yKV4Suj4B9esJkfRxXYiM1d/XHWOKptiFPcCAtXbeLOIu5Iqh8AvH
         MalQ==
X-Forwarded-Encrypted: i=1; AL+hErED/InrD2pSDRrLa7Nf1jCT9Ru2+xPsacJJLkiIpVza5kyRfK9Z51IwRx8xJoKOgsziRYA=@lists.linux.dev
X-Gm-Message-State: AB4q+uEwM2egvDP3go6gpU00QOuQQULhgXYPrqCQ6GZa4KsGfAUWwXz2
	C1x7IlwjtzLkUOcWAP9Cpe3TeAlrzaYKtU1MeAWm9tZ6csxXZntIUuyxjHdbfBWyJV/X2IAimur
	CNdA3BNJcR0yqVW4grXCzJy3oaI1aV+8=
X-Gm-Gg: AZFdTZct3+1/1b9+MDIv9BC2pwQwFpvFPl9nyFd8tfWuX/19wrZPCTjqQh9upaGaUvO
	jx/jhJatYMFdz18JlS1kEdv2/paSHERxFrBfeA5Lgtc5c6GnOzriaad5yM9uRkhnD02dmxSxWil
	Wz7/PrLK2P95RYF7XN8UiFCCADqCxuSixgJ1/N3alS8z6ha+LKFyNRWAq/NDhAismzPi5HpSmwA
	cC0YXxHeEubMM0Zk2wnpgWO34s5OHlqEwjIjSjVd6Y4HFDuTDb65xXhZ0gu+auzcdL/GpRwMDSc
	CUTBqjETIcQlDZyVqlfXd7ryXEcAW5y18Ts16HbSy0LN5USIaX6BhKy7lLEM7ifVtaNfMxDQI2D
	ML/gSMw9Lh+CEwugz7g3A+kZ5zdIizcOkBwvkDBEpY93RGdBdnz0qeeuKcLWiJHwsFwmHUCOM5z
	xrmbDEJSEcnLc/4s5bm78eMlXw51VCP8qbWA8/tKymVY00LOSFgOFOK2GStneMh8etsjkW4xUS
X-Received: by 2002:a05:7300:7b8d:b0:38a:4653:4fd5 with SMTP id
 5a478bee46e88-38a6587c91cmr181984eec.14.1797430861996; Wed, 16 Dec 2026
 06:21:01 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209180645.22996-1-clamor95@gmail.com> <20261216130221.GN87716@kernel.org>
In-Reply-To: <20261216130221.GN87716@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 16 Dec 2026 16:20:50 +0200
X-Gm-Features: Aa3M54ol49xyX04InKkqQOQNGyMPWuKQj-1xOPRxJWNdgKlZIv-qha4lDvrsi9w
Message-ID: <CAPVz0n1=wJ-Av9W=jKGHNiPyPRqhg+jzkwoOK-e_GLGDDrxMcw@mail.gmail.com>
Subject: Re: [PATCH v2 0/6] mfd: max8907: for Lee
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 16 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 15:0=
2 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Wed, 09 Dec 2026, Svyatoslav Ryhel wrote:
>
> > These are all MFD related patches collected from my MAX8907 related
> > patchsets.
> >
> > ---
> > Changes in v2:
> > - rebased on top of 15908e5a31434
> >   (tag: next-20261209, next/master, next/HEAD)
> >   "Add linux-next specific files for 20261209"
> > ---
> >
> > Svyatoslav Ryhel (6):
> >   mfd: max8907: Remove platform_data based probing
> >   mfd: max8907: Switch to resource-managed versions of helpers
> >   mfd: max8907: Convert to use device managed poweroff handler
> >   mfd: max8907: Add restart handler
> >   mfd: max8907: Add ADC client support
> >   mfd: max8907: Add ADC cell
> >
> >  drivers/mfd/max8907.c                 | 243 +++++++++++++++-----------
> >  drivers/regulator/max8907-regulator.c |   8 +-
> >  include/linux/mfd/max8907.h           |  57 +++++-
> >  3 files changed, 193 insertions(+), 115 deletions(-)
>
> I'll take after the next merge-window.
>

It has to be rebased on top of your fix...again
https://lore.kernel.org/lkml/20261213173939.3576603-1-lee@kernel.org/

> --
> Lee Jones
