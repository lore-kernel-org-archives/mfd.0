Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114365;
	b=md0iuu+xdzFIsyOXauvpUA7uXn7LQe4xFAO/2+gjEVsy2jjOP1GTnd0q2vNvLGkjhMo/
	 3PugGcnHNwmLHOEG1+Nx4vG7l0+s1wMBguLeIUelDrbZrOuugWKyjTPHVzXN9nXYVKYdu
	 uwPCPmaG8Og7VBYikWe9s5gBXHa7ClhAcCVVHmWpGIk8lCnBuJQqa4veGu2nI/aqgsjyQ
	 //GOlCbtUCEW/2DCieLQhnmj4mbsib5QLQqU/Fti2ruYHeoeogwwldDNMx69PNfMTKQJt
	 ryLijrO1VSFSCunhArYbewTfakBIcYuKFffZkflP7TGH2OMOehS6Us1GTGUgtoKuxPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114365;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EPtZAhUXfobF9lg/lb6dZD25DUbPsizeGYmN+SOCSK4=;
	b=UvaZd2evx4ZcGvjFvsdxSmCVfl2FeEXpvj46JWmtesLiANHq8O7/REIaFvdv2WPOIaOE
	 DQpUcJd0SiE45ixp3dhCRTwIdiaw+mPWNoykDcz4K0WhLZKaepzF1RfPqXJHQLVIJ1ATj
	 ufz71fIpQloLuqBen5LHjfdePEGCSeUyvA8zYkqdtDtzuQRIUpY2AyxnESnWe0VaDv6Vz
	 I5OrMytBuHO6xq1grVQOhl4QgUG3RBbsGtXhZFqAtzEtEzo+JSGPUp+59JXaKhiy48uYU
	 FtLyFrFTFFFPD+c5QnLXAQgxHtm7t5Ijg2Zege7iv4ZbMoQ+8AyalhPa0+bxRRkXpiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkGAcEuZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4728606A31A
	for <mfd@lists.linux.dev>; Tue,  1 Dec 2026 08:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkGAcEuZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FED21F00897
	for <mfd@lists.linux.dev>; Tue,  1 Dec 2026 08:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114365;
	bh=EPtZAhUXfobF9lg/lb6dZD25DUbPsizeGYmN+SOCSK4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DkGAcEuZ9xzX7lh/hgdbWES55YB75+ZCamjKupqwvn24FuuFqTWx0mBL7TxnKXIxn
	 OG0+14oAzmbNXqM8sRMVtONUxB0qYBaXiJJUChOi9Ck8NoxD6T1Esp/CPePqDMwN41
	 a2Bj0i/WUPZnLnhq7EB64eZUcXk/L7+MK3shnGHDaPzZbpM9iIYvcrdF2upHC84QNJ
	 RduJLYTnUc1jOQUqUJ8NKVfId5012kwZuXBognuPU5cih3xh3nRrcUKCtD23F77Cwf
	 Cft2pH5BREHhI5mSgG3skHzagzN+zvmPj1qztiCoJUkI0u2aZ6JSZdfPYkcbc4whew
	 JjdM/0HEbUs9g==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ab30b3212aso94343471fa.0
        for <mfd@lists.linux.dev>; Tue, 01 Dec 2026 00:39:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEwaEa3B0dsDETevDq4BWe/k83ryNDei089KdfpdwrhKAoslcdBsD2o5Eme422juqfZxUM=@lists.linux.dev
X-Gm-Message-State: APuU4Z/bdO0ajGYiGY2kpw0xjBjl4IlGk+VFWOV+/fw0yDrmEXz0rZyg
	MnY9nlSZhc/oqzRYNIykqfz+tfAyC2LEAYjl9+ATyZ4rZikbi4J04Ta4nfFmolOEtRpgolqfVuC
	Me2N0Mpu66HXK8+e0iOuYC2S1ahnuXog=
X-Received: by 2002:a05:6512:3e1a:b0:5bf:b67b:6915 with SMTP id
 2adb3069b0e04-5c1bc895413mr10341341e87.55.1796114364373; Tue, 01 Dec 2026
 00:39:24 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261120-ux500-mfd-ulp-pll-supply-binding-v1-1-2740b61bd839@kernel.org>
 <20261127094756.GS38590@joneslee-macbookpro.roam.internal>
In-Reply-To: <20261127094756.GS38590@joneslee-macbookpro.roam.internal>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 09:39:12 +0100
X-Gmail-Original-Message-ID: <CAD++jLntYJ4EFxWXvAJatBdKeWFr5ODnR7HyNZzXath9Ux0gBQ@mail.gmail.com>
X-Gm-Features: Aa3M54qZjVm_j9kUYKvNVV_agOg_2XHqgERhbLoPMNZyGbYMXKsYodH7z8FI0o0
Message-ID: <CAD++jLntYJ4EFxWXvAJatBdKeWFr5ODnR7HyNZzXath9Ux0gBQ@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: mfd: ab8500: Describe the ULP PLL supply
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 10:48=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
> On Fri, 20 Nov 2026, Linus Walleij wrote:
>
> > VintCore12 supplies the internal ULP clock PLL on the AB8500.
> > Require the supply on its clock controller so the PLL can be powered
> > while in use. The AB8505 does not have this dependency.
> >
> > Signed-off-by: Linus Walleij <linusw@kernel.org>
> > ---
> >  .../devicetree/bindings/mfd/stericsson,ab8500.yaml    | 19 +++++++++++=
++++++++
> >  1 file changed, 19 insertions(+)
>
> Needs a DT Ack.

No hurries, I think the DT reviewers are overloaded. In some
instances I am queueing patches for next just to get rotation in the
tree, and I'll simply add their ACKs later.

Yours,
Linus Walleij
