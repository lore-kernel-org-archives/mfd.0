Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578292;
	b=fsRDbjw2OINRIqK4U/72y0ELZPfO7GOYi7KQobEnMhT2uvUVmYyUk/wWdRJELLK/8TaP
	 WXEsN1wi0DPMEQO1WulBYH8jyeydESHvaKT76d3BEbONZUvSiMk5iA1j4m1lCQO2Vx/cY
	 n0VLc+ZzNJu4paqETWsFNpDob7u6SkLYLX5MnRU2iij0J37OVUwDaN+x7rtbLZepoFa82
	 OSNqzdSPQytv5WzfbX2glBIb2UgZTvPOymh3y7V2I7qrxZkAaDkCZYvWH8tajci63CRTh
	 MatVRu9mkMpuxnL7w5sheRytaVgGEf+w30VeQcn18WsK1RIzfz7Yz9c8XwfD5fzQ1Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=;
	b=S5pwbgO7tWBgQbAgVJgYiMT8mnEB5DV+b6GN6tgfoLdbIxcMkG/rqOpUyfhtpjVJjaSb
	 uC9iIGyxFSybZM0cP3uTxd3a5WD5MA1lEKCP7lE4Xd0AvmobyoB8TPzwb92SwYKX8aM1e
	 g70p/tqeMz7kcB8WBStI5PaJHZTj5PCybHEo4fftgxazscQzSo+B30S5IvZmbcWW2sC6Z
	 VMBUVg79u0ooX0lr06PAMrV5f094ye13Gw+1hN1BKvdRd4knK1Q1p6BRm5XdSqEvMyHHS
	 DtXwNDmfKqdwcLBEz++LsSCXQWaKH5K7R8r7uodjK4/uOHGYXT/40GBpSlULCEhm8Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RYuqp86R;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9896606A332
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9896606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RYuqp86R
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1235768f8f.1
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 23:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797578290; x=1798183090; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=;
        b=RYuqp86Rc8AFHfhvflGDLHFYILK/Md/mtOEO83OT+zysBJckksI8MpEo18HvIydVoZ
         itE1+Y2Y0qDuaXb8r70ZPNOhbb/2wf2IDzAhMapGNq8iIABkOa5906d1CSljku8sJUdB
         Bt9+z7zOt+ER5Sdg6mhy1amXPrgxjgAyJhsxz3KKs7zb4vWRl1lX0e8QG2c/F4Kj4gaL
         yJCFkZnIOuqrAnYeM9lY9DrATixDd7uCrFJd1ofEzR7884MsW0ulPpA4fhyTr1mVidQK
         aKdvtDItuxfn7xMS7IyRcFDLJwTVFJl01ShGzom69466ZMw1ue6MURaYRAoQjxpJjI/8
         /PUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578290; x=1798183090;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=;
        b=LeZcxPNCV6iFVfIGBZ7jsTtDkhiBOsnV2bDv09uJmIqUVvorETTFfDp+tZR+IyBplh
         FbFklTVcxK600+tJR62Eie+KJAvQnas9lcLePXjZpLvR1WSBj5Vr0PDNPNIM894Uwj8S
         Jf14jzKiSAsVdSlJtlnJYqJgejDwr4RmCMKnxYyo4y73Wj84/rsq9zbqaHr94/mGAwgm
         Emz0yvnUzAh3+GMk9iO3+sM45gp3Dxaath9cuhATY3LsVBFMaAsr2P4atvQEGX66WbiK
         /d71nZyb3A8Zfq2MzP7Gp1uXW2fv2ZUNjWj4kwQz2b4tJ4sPqbIBUYki8Ie94aQFr84P
         Px8w==
X-Forwarded-Encrypted: i=1; AL+hErE3/AAhsfiv1bv99MUNYv6BxOF+mMBiJ8mVg/6U9yXfH0YGvfGhonUBe6+UaOfb7XZfsvE=@lists.linux.dev
X-Gm-Message-State: AB4q+uHHNtJGI+q+as7eHKbqmyrvZaZNI5aJ1KJQQFKa6HVYIZ/m4Xmx
	V787yG5IpTC3K2j7UiRCZQyglLrwR8D2IQYhNAqrdrytxeVxtmKpkL2CMkftSUeZ7ME=
X-Gm-Gg: AZFdTZd85FMovzLqLL2ilrXhtZuxXYr9/iB265fZoYYydUZPP+riCI/5juwmz3FGp+K
	vfx92eYVQpWW2O5SZtsVkQ5nKfdR6LEtCM22OUt7+wM0lbYQ4WVPY7A0r3dupJaK4PoOxMy4lmI
	71zTuWetZuvrWpQMto1I28JmDpdExc44Z2LX8zuqCPvJf3YKs8h8jwRhiwyqbjJtfXwNY8LsHHz
	Px22lf6CratlG6XpyUKj9llMskCWo+yIWlX8FGExRpV3uo+cnfO8gNUS5A8MRhldys7BNl4g003
	FAJcV+5qgm5TbHRBGR4429mH5uB49UmMpC7Ke580EjNg0fCJ8THbZHHljtYZA0D2XnVOX4JnZ00
	goxIi89xYt12/GHNBEgEZRivKDL3qyugt096RzvyEqVSKEBDIlrhd+w9YU+5ymaGIBd4BI3VIkt
	Eo6JzjrtNEZ45djle0nW7or3PosO2ekWiELSHCcf1iibE370lR7iDUTGaRkrZAN8AXiZEChmS0+
	DFWZocaySiUbCcs+e6leiOWEUhZIqG7HxuW/PRds3Aa4tahcGmnhiME734oeF86p2s9W0zbBkc2
	vRgoEwkgHc4RCfyc8+13+g6+Zb5llKh+wwrIWRD0YRm3Iw46oQ4WtHXaLNa5OO7cncbfQQ8IBM/
	H
X-Received: by 2002:a05:600d:1c:b0:4bd:7f34:689d with SMTP id 5b1f17b1804b1-4bd9e0c085cmr58858425e9.25.1797578290109;
        Thu, 17 Dec 2026 23:18:10 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm16518380f8f.42.2026.12.17.23.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:18:09 -0800 (PST)
Message-ID: <658e25bfa6561bf7c7eac1dcf87faed14da9784b.camel@linaro.org>
Subject: Re: [PATCH 07/11] iio: adc: add Samsung S2MPG10/S2MPG11 power meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=
 <nuno.sa@analog.com>, Andy Shevchenko	 <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin	 <peter.griffin@linaro.org>, Tudor
 Ambarus <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Vincent
 Guittot <vincent.guittot@linaro.org>
Date: Fri, 18 Dec 2026 07:18:50 +0000
In-Reply-To: <ayHQrCAtM1DkzFXJ@ashevche-desk.local>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
	 <20261215-s2mpg1x-odpm-v1-7-4e28d6b77caf@linaro.org>
	 <ayHQrCAtM1DkzFXJ@ashevche-desk.local>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Andy,

On Wed, 2026-12-16 at 01:43 +0200, Andy Shevchenko wrote:
> Nice, but please, split this most likely AI generated code to a few phase=
s.
> Start with bare minimum to support one type of the device (I see there ar=
e at
> least two supported) and add feature-by-feature in a form of a patch seri=
es.
>=20
> 1700 lines is hard to review from scratch.
>=20
> Also make a commit message readable, and not a Dostoevsky novel.

I thought it'd be nice to have all the info. Anyway, I think the new versio=
n
is easier to digest.

> While deleting the code for this email to be shorter I briefly looked at =
it and
> it is not so bad, but due to length it's hard to review.

Thank you for having had a brief look nevertheless. Version 2 is adding
this driver more incrementally.

Cheers,
Andre'
