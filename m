Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484987;
	b=vZTi1dYf0Vxu16HE//mC8byEJs5RRamu5KCoxhvgi2Iu3PjGKGfkFoq1hWiHmPvPd2GN
	 BE8HLyDGxpFFg9LtQDiamlAiD1Jhz3Zhwtj/jM0pLcMQ7xCVaH2/NGKbTWSVUmNkROn5u
	 P/N4GqsBxHT9Xa8eEIOiVDP7/Fj0HOuEyJLYKrEYtnRQ9PSZeZxJeuf/ITKcnghimb86k
	 vwzNrVVQoSHajRWb5hgjx5qxZdKXYZZUMV7liAYfJKODy9GZW7eOrV47GXefQahUHH0bE
	 cYDveXqJk6mg523uVTUjtRjsCuuZR8X+zx9B2yTekGs3XtZKRhVxV1BO4MZWfoXOtIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MX74/Y+WiXO5hir798WGlz7R7upG4d92AF8FE7nIYRY=;
	b=Hrk3jbBqM1EN+imZQXu5ZMkjxAwvYJC2R+AyYiuVNaaiD+4Ty4Z/bg3O87jO76wbMWG7
	 0pvnf6AthgHx6TiEuH3QAIlxFlRaTx6Dc6llzJbEsGxm4mytC3BKleihrkyfiy4tkevwQ
	 TrdyjhHeplRfB0OyE41WDvfC1iktH5v05yyQajdqhfsCCz9i3RRbpSSDsFHGZxO2TRb21
	 2vDVs8oDeBl4IfbBE78OgLct49ROypJViICVyr9krXFDwjFBQ1bmpv/czILHH3dQWrpVJ
	 2y2djeiyp1n3/++crdzHPCC7jOeNUpm7Csphj514kr6DoNDIltZoXvJDXHwOf/OE+pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=HwqpmZNu;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D362606A322
	for <mfd@lists.linux.dev>; Sat,  5 Dec 2026 15:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D362606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=HwqpmZNu
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso21774235e9.1
        for <mfd@lists.linux.dev>; Sat, 05 Dec 2026 07:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796484985; x=1797089785; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MX74/Y+WiXO5hir798WGlz7R7upG4d92AF8FE7nIYRY=;
        b=HwqpmZNupYW55BdX8PDrzGLC1CdBVGyz89nXSkD6jvDgZke7M6XwDLOU07gHlPOhNc
         2Z7SQS7Qx1tJ1+D0N6yxaNPzUEZksVivm1KmAQbp5dV/XRkjG5bF69n6BWkZVUNYaGhT
         CiaU7onfyvw7uMUeShoyaxpL0JUK/yg2IPsZ9zRZaawVrXjcxIxWFAJRh+buZ1SEKdEc
         UJp+bkzLLMFdlTiePbekVXdiNTGH9ccDn32J/thSFRjSqlQx3WrFtzaSQwPw2qKwtpOR
         c2mKKLM5anp/GOpapT/EDpU0hsSvWdwksC4m6ewB8Q89mmQdwaIn8ZV7cdxMVzfvnTyD
         t5IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796484985; x=1797089785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MX74/Y+WiXO5hir798WGlz7R7upG4d92AF8FE7nIYRY=;
        b=d3ZOs8vOLNjlrY4MO0Aoppl3QcBwke/CiirMl4Eu9rjfy2P4S/BY9G+FeS5EkZB95f
         8RI3moDvAuUszpDHJYvC6HzJ9I3BUcHQyQY1hEefGr7Ls9PAJWopSIUaE7awvUo4PSiK
         Xmi9FJ2Nw9PiA2ffwNKzXgWXfKMnEmzXMTSUvbvZZ5JGL/l7qT6NE97ETWCD67yBok2c
         W7PNsdCLJJAvyn3l0mlr1L5Q0SOkXA7a557opuJHyB2Z9wdOIS67zA1GoeQ6dhoOzlPq
         ic4T8nuKt/dVIrCEJVdh+EoxHrCkbmq2n9SP0xZ/z8cFOi+4istlRcPIEYasnTKkxTms
         3uvw==
X-Forwarded-Encrypted: i=1; AL+hErGICuvYhAb6SOlShVx5If4riSzOA6RpZPClhs1kacVrlOxtm0iAbkpVYLnkSHGYP72K/xo=@lists.linux.dev
X-Gm-Message-State: APuU4Z+9MocEUmh3VyjUlj+znD31pByVK+qzm2APVBsz0kIWVLCsiVGw
	K33ipug9Og2E4sc1zW9u6AqtmAqMjBolRpX2nJFpv5xnfjfz27A+OTX+IgsCJxA3nsg=
X-Gm-Gg: AZFdTZdNMwKn0r/a87KI6e+vmnIHlX+PAJvO3U3XCgjNaWYioo8K0CORcIt5ZMyK6o3
	BtFWVwO9RNSQBvyb7DkLsw7kYfqN/D9VOBvo3BkZFRqlADe3HXtA9UCdb90NKP+/oUfnhuSK6gk
	672zQjBuzw7Bx/EeO2Hr0PVxO+ud2UZ0J35HueaW/y6SlWNQVt8tnPY6nY/wVBIrd56WqpO9dOD
	X3OTyu0gxBzCK8RRsqH4g6FnUHTERHjvlMjNxAJvSYqfENZf9G+bME78wgeJOm59RosRLFcIjIz
	JW93lVUu2jfVjccpDPRkjr7N1XneYhKi7T/9FYfaXGH8nhZqr7EVYa5jhVB+hyAaxzueNExeNDK
	L027r/ELfJCzqfOtfJnNhNrdCooQHXTohfB5s2gyQqCPlcHFtt/773n9LBJydouGhwBGZfL0WAV
	A8ehV+fSXAV74SM63JyW9W7Hlx3rScxPUeP3D/2fgZKZEtYUg+AH22iFTYCrqvng+VvIqt778mD
	4nEdPtZx2WGv99JGv7KIo3y76BXTH8fGVsshUWY0fKKxcDdwfn57EKFAI9pksqVpO7nh1vs24Zx
	6agQrua640TKeWj8P4InehTl+65dJTBa4727zzmzMuw5ak6emmrwC8rhT3CoAsTFJ6+XeZsgsSD
	kXp/65epa
X-Received: by 2002:a05:600c:474e:b0:4bb:69b2:d3df with SMTP id 5b1f17b1804b1-4bbeb8bef0bmr105033095e9.25.1796484984460;
        Sat, 05 Dec 2026 07:36:24 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:74aa:cda5:f023:2fa8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm244108185e9.15.2026.12.05.07.36.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:36:23 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/7] mfd: axp20x: Add support for the AXP2101
Date: Sat,  5 Dec 2026 16:35:07 +0100
Message-ID: <20261205153507.13527-1-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <CAGb2v66t9kHLNdp4PkOrtVWr0qWF_PU_5TPUL7+06MhRRjun-A@mail.gmail.com>
References: <20261115171150.64431-1-olivier@mgcrea.io> <20261115171150.64431-3-olivier@mgcrea.io> <CAGb2v66t9kHLNdp4PkOrtVWr0qWF_PU_5TPUL7+06MhRRjun-A@mail.gmail.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Chen-Yu,

On Fri, Dec 04, 2026 at 12:57:10AM +0900, Chen-Yu Tsai wrote:
> So I actually found datasheets: https://github.com/eggfly/AXP2101
>
> And there are two variants, a linear charge and a SW charge. So
> first you need to say which variant you are targeting.

Thanks for finding them. The R1 has the linear charge one: register 0x86
(DCDC5's voltage, absent from the SW charge datasheet) holds its default
0x13 and reads back what is written to it. v3 targets that variant and
says so, in the cover letter and in this patch's commit message. The SW
charge variant has no DCDC5 and charges up to 1.5 A, so it would need
its own regulator and charger tables; it is not handled.

The whole series is now checked against the V1.0 datasheet. That also
fixed DLDO1's maximum (3.3 V, not 3.4 V) in the regulator patch, and
capped the termination and precharge currents at 200 mA in the battery
patch.

>> +       regmap_reg_range(AXP2101_IRQ0_EN, AXP2101_IRQ2_STATE),
>
> There are holes in this range.
[...]
> And this one. Please split them.

Split in v3, both of them and the others with holes.

> Missing AXP2101_COMM_CFG, AXP2101_GAUGE_RESET, AXP2101_WDT_CTRL, and
> AXP2101_SLEEP_WAKEUP.

Added.

> Please stick with one ordering for all the objects you add.
>
> Either it's between AXP8xx and AXP15060, or just before AXP717.

Between AXP8xx and AXP15060 for everything, in axp20x.h too.

>> +#define AXP2101_TTE_H                  0xa6
>> +#define AXP2101_TTF_L                  0xa9
>
> Datasheet does not have these registers.

Dropped, and DCDC_MODE_CTRL (0x87) with them, which isn't in the
datasheet either.

v3 follows.

Thanks,
Olivier
