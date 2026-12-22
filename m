Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959536;
	b=PT3IVHkBSs6NrnQpGcb/XTj3LCL8DtJrdtV/OeY4ZdDrgihcUBe70yWBcb+/Rsjk2V1L
	 ciOjnaXzMRaoPa3pOsUnvrPz/7Fr7eRi/hQZTK/GPDRSQkivRIPa0XJTB3eWWJYqug6sB
	 I69vxu5P4pAiVO01enaCm9akBfdBycrqkiSop9DRAkYpYo4/GTqu7MgxwNimoGSXJ7A2r
	 f2zdjCuRmGiEUfS+kmma1PFSCoVtsTmLdl/YAPuM8p/8a+v3WyYpbyez3T/z3bZm867mO
	 hgQN8We50sy+mO2oFYE4mZog5Bd26EgFHZUblHCx1IEPU5Zr53AjNVn87xcugYHWmGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=5wrDO+MXfFCJ+PvVr/Ph5bGDdCYQ5faUgU+6aVxy614=;
	b=nj4IAT53YFV2v8RnsV2CNUqG+w7+NFdNJZMTSPk5tWrazV0DNp4CDc1HKs8eZcMVn6Wz
	 D04SqGL7Y+KoXnOqRh1e9v4hrmLjBUdeTzgvzJpeA7bNoenoys29GvrVMJeiLEM4VCaY3
	 7TYE6uDDY5J6zEj2VXOeVvNDCNJ/Asq7EWqk/+Rr4w7N/qrBMNsEQrxDXA6C/E2IG6DSj
	 93TRzHVmkz3Bac7kq+FI1DrT8GAqETQyaxbgC0jUjl1aMVfvftLh93qy7i1hEBkZPl8bi
	 lkafKl5QccKelZUd40x/lujC2I2lCv3p73fKtIJVdDE/cYLHqvRc2/lm4WCvEiezsEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dptrNR0m;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 024D4606A337
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 17:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 024D4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dptrNR0m
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so8884455e9.0
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 09:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797959534; x=1798564334; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5wrDO+MXfFCJ+PvVr/Ph5bGDdCYQ5faUgU+6aVxy614=;
        b=dptrNR0mTwkSmliUv/HYu/NtzDcMvT9hpSmxf3jL8Rr2FzZ9TqiJYKQU0mmueuWaP7
         T8HdxWMZhrADoTeJNaiWnwxMZp//RpuTeKDk+jtbxnYWoNY8z/12gUtyzngl4+n8NU18
         KBCn1kzD0Nilhfs0rP/OX0Fwsi7prgTj4jrQQONQg8FSAQ+A/TBll9X1Ufo/Hka0Xull
         0hFpNSAGnhAz51WPN3A1CK+E34XKRvMIBu1lUs6uqxcdZyhcUrvNSX9F/jT/5orxKA+w
         wlU8ZdeKEy19Cxhej+HbpK831qaq0HG0rnvcAJkXPGSwt+7PYZoMbXccgQMb1N9F387c
         YjMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959534; x=1798564334;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5wrDO+MXfFCJ+PvVr/Ph5bGDdCYQ5faUgU+6aVxy614=;
        b=euSnme2xruSo/osHjUHZM2VKv4VMlOIC7ZowrhBqKvQkDKPwFlJmZ0FOPoj91MqSVU
         ieqwuAbt37yJ7bB81vahKsfp/2rWYkzpEd9Io4tfKK1eIXVq8nW/1oH69rlVlmx1vI0D
         9Cn3zQo60vPmF+VR4UwOhe+EDje1G+6PU7nZgLMOJjm72UaUUrqTAqrAAlcH3WhbGJ5Z
         Hwp56PPZFuKa6L70np0iKuqP8X5Uyf9/2Jr7pPUkfEmBjJjnP7GfKU+4rbl6ebaVV+n5
         utU4JP1fGfqYlaBx+S+bU7ntjXMJgRQHMnOUA8vI/b0HMAX/2j2ql1JJe3bumwm7MjyZ
         D/9A==
X-Forwarded-Encrypted: i=1; AL+hErFtwFyZJFALCl4O/pytXc+Ykx1V3qH5ibMLAiuOnQYto/gd6YQyGOos5lzh4gCKU55eeOE=@lists.linux.dev
X-Gm-Message-State: AB4q+uGj9pMAItuI3Q8PQEKAgYLM4wFUSBhhwvMFQHZ0A2upblw2bYHH
	2q/9hGqBqr/ndRIpPESmnnLlPImrB+gkHq76DYyixFtfNjvbY27aOAaJ/UabEISvTQE=
X-Gm-Gg: AZFdTZdckEX5J7idLSJt7Qes/+1Lkr1uKZSHNzfzpK1yXilTX9yo8UC1oELdyrKGOul
	FvIxV87AQEWGwPVyF9bllIfu34QJlptZI8q/Bi0xHfjId/HrQ6jCSRT1jJ8fuAV6LdQZC8UtjO4
	YEquFN3TMaoKJXBRnNll10VmC6qCtX9C4lakEyv9/+0LaRSYRcPueR6PqXfNI4hfMvbgnIfwHAX
	xCfSioFjQ1nwe+PI66VsGZmoM4YgVOXHxlqscV3kDw9//wb1yA/KhN/PqW43oTxD18MLJdzLm7J
	utQP/B0Wxu/wuidq3khXRFUy2sAUnm90ocL9wb2yjzWRK4UPq+aNUx4d9tX46Q6YvqkZEzqQtub
	Pw9r7llHoH2oZRefqEPy6e2AiwtF4fE6dkZYAyVzKZUcYVu5uQDraWHQnZjM3n+E8Ilt8yEYPu1
	hbkDEiud+T1qcBmEFL7RXwjWwfnSNhJMGMagQTbwoYW7PEc1dud5C1gP8FNGIZfKnJcc+fY0DM/
	3vtz/QY3ocdLyYjLtcmvpQWssFT9uZFNXuNYpASiTAtmA3orP18vmcQBs6Cr0OKWrKjBb0xoWKx
	W2E8rvsefBue3HxE+/lfxE6XaTcsdk13JZPGnk+LDeOrffvwVJnGwrw=
X-Received: by 2002:a05:600d:18:b0:4bd:d53c:a399 with SMTP id 5b1f17b1804b1-4bdd53ca3b2mr17239525e9.27.1797959534315;
        Tue, 22 Dec 2026 09:12:14 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm21039249f8f.38.2026.12.22.09.12.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:12:13 -0800 (PST)
Message-ID: <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org,
 broonie@kernel.org, 	lgirdwood@gmail.com, robh@kernel.org,
 devicetree@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Date: Tue, 22 Dec 2026 17:12:59 +0000
In-Reply-To: <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
		 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
	 <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
	 <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Jiang,

On Tue, 2026-12-22 at 08:09 -0800, Jiang Tianyou wrote:
> The chip does have an interrupt. The Samsung driver maps one source,
> IRLED_END, to INT1 bit 5 [1]. The regulator driver doesn't use that
> event. The binding describes the interrupt line, but the only child
> I register in this series is the regulator.
>
> I'd leave the line unrequested until there's a consumer for the LED
> event. In particular, the parent shouldn't disable the line during
> suspend when it hasn't registered an IRQ chip.
>
> In my held local v5 draft INT1 (0x01) is marked precious in
> s2mpb02_regmap_config so incidental reads don't clear pending status.
> I haven't written INT1M (0x02) yet because its reset default and
> interaction with the flash LED block haven't been tested on hardware;
> would you prefer masking INT1M at probe until an LED child is added?

I'd prefer adding a regmap_irq_chip for S2MPB02 in sec-irq.c to match
the other Samsung PMICs rather than special-casing it together with
S2DOS05 (which has no interrupt support at all).

Both S2MPU02 (regulator child only) and S2MPG11 (no child consuming a
PMIC IRQ) already register their regmap_irq_chip in sec-irq.c even
without an active consumer. That way:

- With 'interrupts' in DT: regmap_add_irq_chip() masks the
  interrupts in INT1M at probe and avoids potential spurious
  interrupts.
  For the remaining undocumented bits in INT1/INT1M, you can add an
  _UNUSED entry covering the rest of the register (similar to
  S2MPG10_COMMON_IRQ_UNUSED / S2MPG11_COMMON_IRQ_UNUSED) so all 8
  bits get masked.
- Without 'interrupts' in DT: sec_irq_init() already returns NULL
  without requesting an IRQ (and with your patch 1, suspend/resume
  won't touch it).
- Future child drivers (like the flash LED) get the IRQ domain
  without needing another MFD change.

Marking INT1 (0x01) as precious in s2mpb02_regmap_config (and INT1M
as non-volatile if cached) does make sense.

Cheers,
A.

