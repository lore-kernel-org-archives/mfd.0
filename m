Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459704;
	b=bwgayzoDsna1eV3BbsVlZF2UTpVrzZEWxlIpNsD8uWhG1T99PvsDo3+WUTmN63t9P1oZ
	 RJEAenKsccZzbiYZRNlklW46MBAguB6hUXMEjQrp9jVat5EPbFwp1TRr66qUDYGe+mDFN
	 lCvJ2wHI9CLDjSMQMZYGPM8kvpBMPQvZRDzfsyK+WP5HXXXC507a2sqKfOBAbAd8DwMeg
	 8of/JhIoPa5ZBVxQVEA5GMZokbKspYKPz+Q6ZOux5wAolv6okV8fV2B1Z2CEaC6iVcmKL
	 +C2v3ME+NEJgx3FwqO1CxtO9NRWzedyeG6DtFCN0ZCIx0QcnzuEpdUJVjrXwpQjpseg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
	b=TXs8q5U753q5b9Q0e2TFTdLdig3k6uJy+ZLFY+o2OuURDt0i7AulQqsDR8aCtyLcnzS4
	 IFKuI7sbjI1ZiMPtuNfFc4FuqDhysADn+Y/cfVpYfPw0HJsoKde4ZMaFk/l79Sv/6d/nl
	 mEh4RNQfRswr8LN/uKDsh47dX/lcrFuxz0jlkXzvnJ8B1vn7xCIPRYirUrSFXk//Ev8A6
	 r1XxyV1+4pqfDXkuIh1vPqFOUy1xVdNXthj21SpqWw7hbbefogU7t3KmamfJAuw3rqJK0
	 CFvGMSaPMt6K6pX+Zm/GqqHvS78kQK3/jOa0LOueHgVEHnBMcVH4fGso4OFZryP/3HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJb4hM+Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2E1606A682
	for <mfd@lists.linux.dev>; Mon, 28 Dec 2026 12:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD2E1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJb4hM+Q
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b95772f672so12193527b3.3
        for <mfd@lists.linux.dev>; Mon, 28 Dec 2026 04:08:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459703; cv=none;
        d=google.com; s=arc-20260327;
        b=ho58AK++Mdy7d8D4mCsfuMc76Fmcq95lQ8gf++6uV9oa9StpaoPSVlZmwAIsGTpl6E
         y5VFDYAOcWxvI9elNKrhWUGeDaSWaRctrUZPbYKZsaiacJVD6UQdLCAlRHT0vs/QhNTc
         zfuHv3Bs27reFvk88J0XBSQiRNBQnK/P5AvcmRjnjEAnoqE0HMjkjuH1RbFO0mtoe35c
         vWIxKiDBYFC3G2F6waqk0I0HwJuZgbQq5CiKssRuwXzOhckh+5FJdE93Er2CzNgq/nIB
         Sv46NONE86XZf6Vl6FU5M2Z7txKMuTl7atyitnyUXkeCBp8cYBtI/F/8HtvEJNCo/q4A
         Nv7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        fh=1ohg0cR02POgD7N6AxjIEbKnIRYkUVXJ5T0sUbFWDhs=;
        b=fQKaOlFXzqc8Qe3gSRVNmDJKrSZsd0tY/x+H6TqPQ9Fq14Ig43ywZ0bhkLqYcjhGrp
         quxbYC9GUQZ+GLIPKu7VxgV0xhv7Qn6gnG1pkRSPHA69x+37G2+HVbtLhEeQ7GXyWym5
         ZSAk4BLwCZwTpwVwH9mB2x7R2INcjBn5r+rGwcczeB0fYE9T0h7IbFyyYnbD4bJMWqgW
         SODLpBiku4F4BhqeEv+VsHYf143WfW1SVwQvqli/DXmdWD5OlamuKNynR2Fp3xrUIqRJ
         obPpgX5r/BlY5dHyPsgrE+Hx5iIyK5Jdnle8If0D0T7TrZSmdq2NLL8cF5RcAVaHAu4q
         LJMA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459703; x=1799064503; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=aJb4hM+Q7roZ8Wc2zGY9fnbjpLWlwu4o/pxGZz7Ga6X147NqIaD0R6+DbhI8YZmpUx
         trtxK0HC6xuB+bM8Ex4A5cS3TRrLYQScL1kg1qVJf36At5NJR9ATTjh9r+hL41oT72cs
         iCW1GimLvaeuXIY22Y7NrYJLUePY9umOjDrLfor6wRmRiydkz2ZheOhbWjiXWzjbpF2E
         HJ/+D+pnQkR5qE69nNVhdRh2/Pzs4o9pFQWaFAwJxaaTTR9ZKGQm3ZXx0THLb7kc0htd
         sZXl5f1PEyM4S6TIxgy3w3U2wxqStZ6YDyozCoeesNfAQxcr7rQY1vaxPHF8MMq1DSls
         /O0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459703; x=1799064503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=ovydrs8F9lKwQ8I12sKGqTuawwR4cD8SmF2lt38dH0ehYyAXKj4YeVJMXVhccPSMN7
         noEHgFlng7Da2NB3jCyKBoPMkaQ5tGXgtL9PffC1qF6t+CRY3hQJuVo1e/ScyH0wi058
         TCKvaFkk+fAISsWVQg5GyvPToUi18uUpj/Vm0frR/iiTBsdjJA08WcdtxRz7ubdO2w01
         ecUdLbW7RjBWWjb2p4bXnUusNJ4VCmd4w7EE+RjmJ0gh5BCtXyyYrSahdi6jrQAtb7ZN
         NwZM9Fx5DDtsz+1QlqqAXR/mE9Mu0hjhihDDFPdAZn54EHWGcYyoFM3qF/53Yc6FN/sJ
         samw==
X-Forwarded-Encrypted: i=1; AL+hErHZ2OVYzVY+VN1s/vsNIhPJTH1v+RCCzoKgPphFKrmRttSTi/SvmjQ8fQrKG+/RSz1oDkU=@lists.linux.dev
X-Gm-Message-State: AB4q+uGBzgaPHnsNVLMcHhbCusdZDkg4EYAr97FlMFf4sk0MmzqXEf0i
	Ygix9j5H5XWTM77bha9UYM/9JkIVzdU2lazsLCyqthpqsmBwGQi3On4gXP0TNgn4958q2aIZwLE
	1EbCjmTbLBfUzBkgcwab5yEOXBHESHIE=
X-Gm-Gg: AZFdTZcoR5JU41hvtMTHdZLOyzmtKvsusTpJlYpiobsISSdaXCS6eduXTX2B6DplrHE
	Tpyd8uwSig+2+otfakeVQDmTVQFakCtRTsTuF68hrAJ8/XL8B50vkwUSf/PvFqhJH7jW6ig6S5E
	gI5d5e+JKsX4NAIGSXtS84PpmnWuUs4NOWz8SG7uvEeX1JWN0Red9Te/L8T660+jz+JmBEZelqn
	mia2xkr8IQumRMHIC81gNH5Cz8hTvYdhEVjpwgcKV/M7tjDpoXcvb8DiWplp7Opx8sdd5miOvhu
	KNPNJdTYE4tpgiBxyuutINUqDZ0/uqhcj7qLfav3wfAdyZFURfGtw2kilNoYgvDuLNLoZUQpwqQ
	H1xCrELw7+nAsTHE6PWgLQ0qHhsEMXaVs7srMp4Z8JwxR4MTqbHQByp0kGV454L+mbcNwdiJKbC
	J7yTe6wVK4O9tT3jktTnMv+VpMP/9ZK//3ZrvfVuqCtDRWUiatuEOJO4Tl5HBaGtAhuMDgGAzRp
	dqQWiyVUOECqholPker0Ojf8sosujg9PXX5o7y4imk34AD7NOY8/4Wkoz4Bc9xa1xoQbkw8D7An
	rP3XW7XkMrCvevsm5MENYPtnRhlYJRcIsJGo3WQ=
X-Received: by 2002:a05:690e:4006:b0:681:f5f5:3ea3 with SMTP id
 956f58d0204a3-6820eb723bbmr6153248d50.37.1798459702649; Mon, 28 Dec 2026
 04:08:22 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com> <20261228113320.30109780@jic23-hlaptop>
In-Reply-To: <20261228113320.30109780@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:07:46 +0200
X-Gm-Features: Aa3M54pkHcfDxmNy-8sOirGOKkkxZTpWqf2ldsrdy3S4no96dvfQP_tazPZ7-cg
Message-ID: <CAHp75Vdtm6hwy_DwNoeb0vxKgBEQRX61Ey2N_DTh9qqRsJtLgg@mail.gmail.com>
Subject: Re: [PATCH RFC 05/48] driver core: platform: Add platform_get_match_data()
To: Jonathan Cameron <jic23@kernel.org>
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>, 
	dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Nam Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:33=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Sun, 27 Dec 2026 05:55:09 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:
>
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >
> > A platform device can be matched either by the firmware node or by the
> > platform device ID table. device_get_match_data() handles only the form=
er
> > case, so the drivers which support both have to look at the ID table en=
try
> > on their own.
> >
> > Add a helper which checks both, similar to i2c_get_match_data() and
> > spi_get_device_match_data().
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Good.  I've asked a few folk to do this as part of various driver submiss=
ions
> over the years, but it never quite happened and I never got to it myself.
>
> There are some sashiko comments on possible use after free, but I think
> they apply to paths that don't matter for the ways this will typically
> be used.  Maybe it could be hardened though so take a look and
> make your own choice.
>
> For me this is good enough!

The very similar code was already submitted as a part of some other
series (and I believe Jonathan in the Cc list there as well). Since
that one is not an RFC, I believe it has more chances to land first.

--=20
With Best Regards,
Andy Shevchenko
