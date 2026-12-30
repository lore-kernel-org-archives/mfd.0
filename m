Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659687;
	b=of+B6evSQ4V6Q+PUJpQXgoKHQ154eRLKmaxvy2TJOTd7NVj4TPrMlq1m9OTY0jWabTfA
	 rUf/0r3/SuBYR+LLRoSs0lAM8fE9ysXPs5NL5oKIC/6JMOmtaIqKGG5Hie8+cUZyXuTjX
	 cb6hvaALnmsSVQXgnjskoqcPNe5QrZL0ZRSp9GPi4JHBIT5QEk/00Yx9ZSL05hB4QJ81K
	 T0qBQ1w1ZehPgm38B8nbgJYF9wrYDvvceNgUXU29Dt8hlmYhhm9xAW72G0WKsStORR7W8
	 XoInSUxIHDwnfGQjDpUck4ghat41JVfmi0faHt5tn8Rbc/y8FYlRUoj0LqvTtpehdTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659687;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fuEq3FPSgoYTrf45/9sIjAK2ponL+OecGyaETGTb8u4=;
	b=5TmcQezt/VGt95d38mLN8OicrxDlcQRdUDflH/cphltht4yjOs2+CGg5+rmyIeeUIMwl
	 LOmLDT+2KrshBntxTYE3tLY8fPHgeuV8mRMHF82mWkdxvxDvEAi5yoaaddlWZtSqj7SM1
	 Zv3nubvGM6456BcKogJkxL551L8/q+FVvq2D/x8iHSHVobuVcYUVzpH6QZWJwS0ErhBtE
	 +G79aov5esaOBFJrikQIbC/PknVsCSSQ7X9vCcAzzEE5hlmbqlJZ8oSKK40uAs1qvRyIs
	 l7Q3N+z9oBAUYSdWlshQnR3nNZBLQSD+W83+zcD82oHC+/mTgZN7eN3ng+cAn6L3zmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyIuw3Vq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1CA606A68E
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 19:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyIuw3Vq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C11F31F000DC
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 19:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659686;
	bh=fuEq3FPSgoYTrf45/9sIjAK2ponL+OecGyaETGTb8u4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PyIuw3VqpGN8T28E8t+HcHJfAu9PwlEx+KfLil61qKxa39/gPdh6la894zUGeXw04
	 3pCoWdYIbPxkE80mSK+7MNLYuvMEDpI9wl6UdRfXn9QW9Dx6M/d9KqtgAt8uDvj61p
	 dk1MnNzw3lCp0Fzr8/Hc+Y1E8exGevSbu2tg0+6xwtdwovlt1C3/PCcYSpXP/ruhL9
	 fIIp9mqmsS3wcPA2kSjBwalAkYfMghSEXS0yViM0d2Ifw3q3jZO8xeLrkXGhhTWiKD
	 iuGmbKD7ruROCJgcpV6RvMj6uN+tTKrqFm1hwvccT/Jvg/FVEcuQrnDBcLFlDvYMOY
	 LDY0OYjD5b6QA==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so10512131a12.2
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 11:41:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE3Z1RaMNDA7fiY3IzWUHBEodFHeja9Co8lNIJp3U7kHEHWnBpAX74e1iKWNDYHsVuGgQQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uHlqUL7m9I+rpCPkxgMHnuX4BKai9++p/i7N5Rt4gXESQ54+1LM
	0ACmUPU1TP27mTikhYHUf5hwJDVGYjWZL04jc+jsmnbG7XSi8pOKQebgj7pVtJdIcV5Jh6dlaZc
	iFwItpg5kgozBG33cU7x28tWJZp1c9g==
X-Received: by 2002:a05:6402:5106:b0:6b7:8ace:4be0 with SMTP id
 4fb4d7f45d1cf-6d2fed37720mr14120749a12.15.1798659685409; Wed, 30 Dec 2026
 11:41:25 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261111-dtbs-hisi-v1-0-6c9f5f80716c@kernel.org> <6B0934D3.3020302@hisilicon.com>
In-Reply-To: <6B0934D3.3020302@hisilicon.com>
From: Rob Herring <robh@kernel.org>
Date: Wed, 30 Dec 2026 13:41:12 -0600
X-Gmail-Original-Message-ID: <CAL_JsqJ361PdokW76ZSACZKWYTYJ2_yLYTqu7Cx2iWDXAKyFUg@mail.gmail.com>
X-Gm-Features: Aa3M54p902_7e0LTZmndDwxYEcGAKMHHbbgedjRA-lloEHDoXVMUTK7bKh5CGOU
Message-ID: <CAL_JsqJ361PdokW76ZSACZKWYTYJ2_yLYTqu7Cx2iWDXAKyFUg@mail.gmail.com>
Subject: Re: [PATCH 00/12] arm64: dts: hisilicon: DT warning fixes
To: Wei Xu <xuwei5@hisilicon.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Lee Jones <lee@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guodong Xu <guodong.xu@linux.dev>, mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 1:44=E2=80=AFAM Wei Xu <xuwei5@hisilicon.com> wrote=
:
>
> Hi Rob,
>
> On 2026/11/12 3:40, Rob Herring (Arm) wrote:
> > Another batch of DT schema warning fixes for HiSilicon platforms. This
> > fixes most of the remaining warnings on HiSilicon platforms.
> >
> > It's best if the whole series is taken together.
> >
> > Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
>
> Thanks!
> Series applied except the patch 02.
> Maybe I will send the PR in the next cycle since the patch 03 depends on =
patch 02.

Sigh. This should have gone into 7.5. Without patch 2 it just causes
some warnings, but it's still far fewer than without the series. And
IIRC, Lee picked up #2, so when everything is merged there aren't new
warnings.

Rob
