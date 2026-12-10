Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861637;
	b=VmnTJzmviRxOqOeRXDntyl40O9cnFnEECz2sVT8rq1bk/zAhi2WU32mMe8ayqW3u94hz
	 1gZWW7FumwNZ7Ce8leND3ZJXEEBt1IO8lYN+BCr+cfwC+s4TnDiThFw4jpwm5uo81k92r
	 RTtXZIBLgcZijMZNu8J0D4D3fKm2klVG1rlLr5EMlAHoqzHlcjpKORIPcEoAsqJDeC5O5
	 jALYUsLQhfEy9o69mVAYy2DFXPn9qpnnCX1C167ENcgQobU4gkaL+jeHfyikFgYUCKfj4
	 g0pUVLwuWY6pFTNSVcIWtG0UC8eG78FGx5St7SlIFeGHfQg3P5bWUrJXa5misRw27PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861637;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oQFzjWHfl0yWflQKrxFkg0rb+bW82cVJugPH8kSaCAU=;
	b=wOmEIn0khIReTJqi8zMV7Xjen3DxgyAkItFYMg3CtmiocOQJX00Fb/tpvkLgCddLt5Jy
	 AZnkQCsHtXq97KOBEnVWzLDIduq07ldLSDbtV+Nzr+r9vt/rM2MDgh3x9/yud1JAgz2NI
	 DdMcKpBFGeUR+Ja+xPUbQjmSFHtSkNOdZO0uVYHl+MPnW1qp5giwxfsN0WH61BLGLuUIr
	 unvoiGukh74howbmgTribb6e98qbtlFniMm53c2At7RzR4LBPaI1lN0BMvI0RYjhwtJAT
	 omVZcd+VxOWTQe8WowoOn9mGl1xJMR+n0ucG6AwZrm5M4buI11Fou60Z4g9XRbWWJTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwzG4Wj9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E434A606A31A
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 00:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwzG4Wj9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEA0A1F00A07
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 00:13:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861636;
	bh=oQFzjWHfl0yWflQKrxFkg0rb+bW82cVJugPH8kSaCAU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WwzG4Wj97YIQwcLJHni7cXCJMRyXMeyJ/arAp0QAafZ5RVkOGF6Pod9iojR43c/G+
	 NJRkjcYWPqdNbZxlwBdrfAuCdXrQWoMdquMv8K2xcYk2TEflvsyNE3uX+yWvKFJ/7s
	 8bn2hQR+/KkCz0pJAw0StZifHEeao67LLHYfeQgRgT1REt7xFlm4fOGeLw277Nvybs
	 JK0OPx8rniRljgpgcV2DsSyZAl8BVbSHCD9aOwnU0ocoMj2oze4JyBytjL7mw1QrRa
	 gXk1LgGr7gf6xBIu7TClFiyOfSu+sG4wuG8iy3/x/ORS4Kbaw3gR/yUUzFfXaPMQYP
	 ZHsjeXQ5o9PwQ==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso1014299e87.0
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 16:13:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH6j82mP4H2O/+IM66Qe1YtunCbb6TGBcZ4Bly5C53U5j2tZL6aGVdY9OuKGi6zocIycuM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEUar2OJcW1G2KI9a9SELLN16Y7EuPFANYi+DNQUL8tWj8mCovo
	FqPA3wOOg7DlUsb753AKG8t/LoDKvpFbq3qrpY1tRYAOTuS6xNBCpca3nh2QUwZp+4ahl1wKycD
	meegdAzhDqek4mykBLvpzQvEyu1YIK1Y=
X-Received: by 2002:a05:6512:3441:b0:5c3:bbf6:48bd with SMTP id
 2adb3069b0e04-5c3bbf64908mr455935e87.67.1796861635559; Wed, 09 Dec 2026
 16:13:55 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261128-ux500-prcmu-clock-move-v1-0-77c49daad1d2@kernel.org> <20261209163241.GR12361@kernel.org>
In-Reply-To: <20261209163241.GR12361@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 01:13:43 +0100
X-Gmail-Original-Message-ID: <CAD++jL=KH-iaM47cW2s3qC3KZFbMF7i74d3qGDJTMOc87rKj1g@mail.gmail.com>
X-Gm-Features: Aa3M54oisYRTbqxtxuT8dQVtI6Pc-4flm_3r-Fmbiy3GmNW8AjoymCM5oiEh-So
Message-ID: <CAD++jL=KH-iaM47cW2s3qC3KZFbMF7i74d3qGDJTMOc87rKj1g@mail.gmail.com>
Subject: Re: [PATCH 0/6] Move DB8500 PRCMU clock policy into the clock subsystem
To: Lee Jones <lee@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:32=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> MFD patches look okay to me.
>
> I guess you'll need clk Acks before it can be taken?

Yes, Brian has comments and it will need revising so I think it will be v7.=
6
material at this point.

Yours,
Linus Walleij
