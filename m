Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797955791;
	b=G4F86i6V3ZuDIHR0DPbutourRMZAwUFssLaEs/NQf5kFs+V+2L9xYtWDxHqX3mMw5l5b
	 L/dIabLNCyVeti9CqsHzNlASuMmLiILjOqV/e2+wIWdcm7QVn+xoKuNSu7u1YNtWZRMte
	 NLfQAbOngCYpBcVNnGtrFpUlA9yH7MRJ7tKdqM693EUI2PW6OgceItarxAFbF4lc8hQXZ
	 52KR1EL6dXDIOpw68XyPIWeMqVplpsKEJRL2o5eB2M+nEk+s/ow2knudkL/oz/6f9HAAh
	 dLJ2sK1MzHSVMzOXzv8xkE8B0vVYFQ2IQP4hTEEMNHmKqbD4NnhZal/dDjziiMtR2Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
	b=MPB+8MMz4rtYWBT9FO8i2Zu0jQfC1y/ogDjgP8xkpAgBYo1UCk6vFBXwj38Y3iTIJ5T7
	 VbncCilb4A4+GJrt0ZRjoamscWY0dvAfqWptSN1TY1yqmzgPtWPj8tWsJA/f4Zyf8mikV
	 0FAOvPXvVJspqc6Ib6fOUwYcMG7OQbv5EG6wfKAM6Y4cFZL+SKu6w721aHui3ZsirNf0M
	 Bhe8+KHUUUafEos4QLeeN0oDtPOQdFPI2nNFvg0urwvQPZOWYynpUVLlH9pyowQEwhYxS
	 XrjNNfmXL7Pdvy+yNb+jrIMhr7Fhgj0tt6x0X/KI948iuUS8bV+qMRdh1lBw92XlPJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnnA+pOA;
	arc=fail smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B268A606A6B7
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 16:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B268A606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnnA+pOA
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-518a783d3ebso117189fac.0
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 08:09:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955790; cv=none;
        d=google.com; s=arc-20260327;
        b=FoyUBWFuqwKvTgbX88r/w766zqlIM8rj8OkhGqMNutDvVWHWh8KlWJ4zvNdVYIeYvZ
         ruVvXxFCZJoclYtGyfQTs3TGTthskeoEHDTQnH80F436os7/eygMCFoZGQY9eJWQvC+K
         lDFcSi5MaIrAU0VTWmUYUrZ0dOl6PpPLbThEP7ixswAm+/qdo4dgIefNRY9FakfgACVQ
         2aL5d2lbBk05pI4cOwWh0Hprh24fbed8xOAWbkSV9jG0TRVHLjJi6i8hRTu7HmDYOil8
         iJjC7AeWhX70e1LP0Y5iuk+2n/eNhQVqrLeNEeqQJg9wxLrq+h2cBm4f7P9PmuZNGTMs
         EZtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
        fh=E8WNToY3bmbHWLckHFzkY8BXr32Bx5KRXO2h/69VVT4=;
        b=TTRjSvplWt7Rgjlyg09/OawpG6YzO9dCCieg+2aJ2ejKw2mi+dZdt2mZa70Rk+cbgU
         YmQnLLDNYv9150asTeTij05XiFH3BbhZR3PxKMpyd2Ca99eH1coGw7kRldEwfl17o0pN
         4dYp1pr3P7Mbo+9ol2q1nGuPAj7gZnyMvPvhyzreALbcycJjvnG0R59Yx6IRqDL0Sx58
         VY1hBIkumLvLlptAvCFn1YGS/HvNPDmHPLnMdDRycs4kISGx/NUiG3hqYWBaARQj8q9P
         leJO1EapsxUqBMj4mZyyX0wp5A6a+pFkrvmzokPlkpqJfg6oEPqeoaLcy1YXxLEQ3HGY
         3dCQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955790; x=1798560590; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
        b=YnnA+pOAdSRrkDjGVq90VlhLXDir0ay6ueZQBLm9s93lUFu8YxScJbtQh8D4eQriN1
         YldfT9Ig3aw0jh6ngXohzB9dAb3nXALbneL1XZkZPvpIw+nNSQkMy6N7FTWKd/+kJzYI
         9QwTwunyUII0M2mssURGCIdxy6RqDmJASUH3oyjbxk9Tu3LnDGhVLo7uz6C4d0G9GcKs
         gwYYD9FHLSsMsetpwErtr+bfmSfBZTzT2ZRYFO5HZhclj7lKFvvngWNDWjRpHOdqKKda
         7hQx9gd4ahank0PtXdhljHetCyrulauCHrrb2YjD3TTTp348oOfYxZl374c2uOo+MDhR
         SCBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955790; x=1798560590;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
        b=yxeDlq53KxpZ86HOgWD3tTVyEngAYsjw9DiB23hag4XQ4qdWDeVe5K+A6pZp+1GVOl
         /Kfmj0iQB42quJ2Y9YV53D+fvpkzdIoduocQD1m5NRjyH9EHLpr5XpjtosqKmhNhm/is
         gQkx6wmkM3iBIKPCfMA/41JbFXJRrNRWsxxSN1KcIqsftD80W8G2mZLLf3nH081BRr/N
         Hjao/vvhd2BZk97nvoXEguNGT9COJoA4WMtgY3bBYwziXXB49N1KqDi5oL14iVM+IFTH
         sRnbCdIoY+TbGREQOAMHx5uaCGj77DKpyC+B5IUfQrwKUTJNBdqMRrZLwj9eCKNKF98H
         CfUQ==
X-Forwarded-Encrypted: i=1; AL+hErGRen/MhEwaUCFfUQJXLv8aRoI4TDPKKcbPeASMKfieFUxy2YADy/dCXQ/wf7v4SKYOZ6Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uGL5RIew1mjNI3B63/vl9QJg4Y+7s52sTKthoaWjFG79hOKDFA4
	JSAcozpiF2MawLqOu8YUNLbS/2hLEBqQgzxjKFGd893rGHqhXVZhViGBPd5z9vZ0JlLHDuVgKOx
	6t1FHYlCBchjSk1dcqK6nRUnCVFCt6b0=
X-Gm-Gg: AZFdTZd0rl4KLXqOD3DkQDFvPVknH8e5r10yXkRGFNy0RCDNWXhj1Ubk0Kie/65+KHK
	ERJ+g+Y7x7Ul/lBMots0VD/vMBjL+jy6BCapiJmtOD6WkbG/KTC/vBmfa9tJdHbV7HUF+92MypC
	KuoKGoyrGv9MDeuWq9b0Z+ujzFfDv9vky0KXeR3erlMRve6VvXsWTnw7QmeekHMx4Z44Yz43nU7
	SUs67sPljaiQzNApU4zmFxyFWFaNjES03WT4twJwTBx1CnSmznu8yOrGEq2TtPz+0N4x9y9si4U
	nPnZjY3itulAIa2Qc2Z2q7WbTgyjQQ9RcwTC+l6/xMh8mAhGJ5xuaA9trT0oZRP8xaIGVkK3OG9
	qNk1bnX4P+GmNVHinsfxN9L6NOLWDdajNLX1Kp7DQaJpC0bsvYqQVal7/MA==
X-Received: by 2002:a05:6870:c49:b0:519:92ce:7814 with SMTP id
 586e51a60fabf-51a79a87899mr2183516fac.57.1797955789720; Tue, 22 Dec 2026
 08:09:49 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:49 -0800
In-Reply-To: <20261221-therapeutic-amphibian-quokka-f5349e@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com> <20261221-therapeutic-amphibian-quokka-f5349e@quoll>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:49 -0800
X-Gm-Features: Aa3M54oh8jbjJxPL1FrLJU5nwPnjN819ToWCsnHPIlNetXECTf1lU9Fm6hxVsEc
Message-ID: <CANiBRxfy6OV2x_axsYo=QWq45tKWxCQSxwwGNAS=U-oiW5rnJg@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
To: krzk@kernel.org
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> You should provide all the data of regmap or just re-use existing one.

I reused the S2DOS05 configuration in v4, but that left a duplicate
of the uncached S2MPU05 configuration and no upper bound. In my
local draft I kept both existing configurations intact. S2MPB02
has its own 8-bit regmap through LDO_DSCH3 (0x32), the end of the
common register range [1]. The entry at 0x65 is variant-specific.
INT1 at 0x01 is marked precious to avoid incidental reads.

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/include/linux/mfd/s2mpb02-private.h#L26-L81

Best regards,
Jiang Tianyou
