Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798031565;
	b=snnVvUOZttaebaL0OAnJOpkilxwub+eykhvOFuNlave+fjdGvqE0UjMcj7aXj9zLSAVS
	 97Jiawm1So7jnQRki2ceAkQJfsXelXTNiOnh/wnWUF3nOlDlCKUfoE9cxegE8mQe0pYqc
	 o0UBSvuKreY7Yi1IbeCvOMLbIOsa2hd71BmWe2XuFTiuWOJt9SiOMZjYlTP1PYT1AuU1j
	 8cn2GIXGPpBUTex5/6LC2mMyjldaNGPpO7VHWUMeHFMRMLKVGGJAC2YK6JXBNIiZwBBTU
	 PMrQ4K7/dbIP2IkoYpQWcT6qvVw3hfKPwU13GsMXXgGp0eMgkLv9z+tIOIaKd5N5Jew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
	b=LGgZ2DICvoBG5yPCMbrYhLkzFVZ+Y7eme0t/bzW0AlwMaVv8N4QChTP2OSKIM7V8ae9u
	 Va0GWX+3Neqntv2xYTO6xr8kFW25rl+W4ommmqUcefVfflVVkov/OSRkeMkcaHHpUS/5U
	 FLBTfwc7vTYUh4yrWaCbgFZIK2yfdF/GyKlx1G2ukbF8r0aT9VeZN5e7zdkMDHJGBf7sJ
	 HWeMH6xfmgkoFhgFE/Hl3/RHYUaC1wHgB2Eg1e+qdWYbbxm5JGMTYLfqzx9yUz+Dz0GpX
	 vLW/AeieiSg7aEb3OrqMX7Owm9zI6QK1Q3EcBQZIEasYqAtgFbMQuWAQnL6dmzoEang==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmgfCSWU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD98606A31F
	for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 13:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD98606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmgfCSWU
Received: by mail-oo2-f11.google.com with SMTP id 46e09a7af769-86667e950fcso349787a34.0
        for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 05:12:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798031564; cv=none;
        d=google.com; s=arc-20260327;
        b=cC2YGlG3ee0QKhx8Tmm7UM6fLphGTWHVC1hARe/Hbr2rFx7a+VHk2/duYLjiACYEjL
         msRYgXyZdJtIb95ymblpNfJ4osx7RktmpExLXM2zenxDpOA4vsQxnRHGuxEUykSen77a
         pEIbKRlVYGxQtsAl4PcNp8jLtH+7gfBOamAW17Cx/jqJndlI1Mu7nZcT/lcsSuVAmLJS
         nYbRDOdoo46DnDXCakTzB9OAwN8gCJ/KxTJYnZ0Hb7EEM7v3AfN7UcHctcaRVP3UqiPv
         C+WHEP9bdu4MS4/wZKjbUrkjd4teOB84utEM8Jrpuh9I2jSUeqIwq2QngqMsWY+wSPIV
         f4IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
        fh=sdaPDNI/nqPxjYTOcLXAq9ob8Lhs6egUZq9JOmlarHs=;
        b=EyLNpWubb5ijayqpAVa+4vAhduRmJtHYqBz5FcmAYeqlZGSWK1uPq8fmRsfo2yBf+9
         roj8U/cR3uM7BiDKMREDQCCcMLNZ6MDc8ROcFg/SCaqR/glRKv0YacA15rlu3IcnF8UV
         JNi6b6VpfqUdfAe+Mt1jUyLrRV4SDasMkYWJCfzNeHIYYssDPLMGSkuhHY4RMZ9195D4
         lHZENnN7hX8u01ej64XbSZg0pHv4m28Ts6JVF7sOkp2kWUS36eM8N/hsQOdvdBGPEgZ2
         utbC44VGpXysFq3CKY4wfAwB48cu7ikuTQfHbpHYtVrKwLBwp/tTJ4AdorxJbc1TS2GK
         lIuQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031564; x=1798636364; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
        b=BmgfCSWU74kXlFoLjQ9FYgEnnAlHSuIJ7YDBBsiDPAz43TjUVIWmV020CZ37VGkxwU
         fDa/FQ8LJcMBX+fc6UMfLhAAqFPcUFcPsQERQrtf9jMEN7hATzvQUbFEd/5oh+/GYWC8
         NHHe4h2PJWylG7JCGujfCS6N2oE8QRp9BeJHQUqM9HSV/UgFr2kO/8WNk1Rl9c+H6ROs
         cdjJZ41w4Jb7Ufi9K1bwX15758xplb4e2zxQvPO6x5LLlcFadfzMCjgu2xxNJeSUVpee
         8jPHjaoJsDZ/mGZhkn5lO0UuZLlfPkTGQ14QhTVAYOhRGXk5HzA023eRy10VgrWA0goB
         8tOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031564; x=1798636364;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
        b=1pEXCNRDUDRdcCDVLqMp2436Xi8RyoYSdsd2cYlVBlxTjKoBYaAxJpCrr/1qnk87Yk
         nKCqLhw6YXMW6zTXKAjLEc8reOmjuBVJ9lu/1SW/P8Jsxh2pbCfa2yjj/CcK6jSGcS4+
         OpgvE42KZoeaD/G9GdNIWY6Gu3uAJEi5OI02AwJ1diE/ulyYWjMBFB7yghmj/Js/nt+w
         VJ48UMxQAc5Rz+kVeVnEvypBPJ7sNKX7ZrHXkgcZsTQD7zMcMewBc85DYt1RI9WLoqfe
         HoV3LlKVsS4syVr/RuJfdm0p69XEoqXtF3q2D+AZ7tU0N3xb5rXdyVTKP3oXFU7RYcyL
         Wajw==
X-Forwarded-Encrypted: i=1; AL+hErGV4uc9fBS2FZ/GmXWuYMxvafOXHButSrl5oELE/z+H7KxiWm8XPVshNCTEBeCEJ1LFYWs=@lists.linux.dev
X-Gm-Message-State: AB4q+uGPFLIiOnXvJrq1cA63bJ/oHerTW77OjJZ1y4LqKTOTP1dykyB9
	+nR/AVnDO67MFitUNCaekxoopGlwk7O69n6QqtKXlFok/fqCmnEJYiQnpdCls+IM+upsOGmp4Br
	qA/oRJdgMYMVPF5CmxT8aZhNxHC2S5dU=
X-Gm-Gg: AZFdTZdPCvWTOT44sXNhZuKD66WNN3Pq9DF8kHj5lX9x4MxZtmEHhsqKWzBdaMWVBVE
	FaItOZ7+bwSAaRSUvEvV3emS1q2DVg2AJbVhIOt8nc4AosN7sG8FnKJ7PRvGZRvxFfdOgEr+OsT
	Jmr2eLgudGzBLEnvoAGfUp4p2V732fSsrOCYsyJVmfO4wU2Vb6yE+ZYj83Tut/jtzTfoP3gcBVV
	eeOYfWY4KBgSXXY2keOuefFtYIKToL8tLbn8GdhqKixxpICpQI7n2iB2oTmay4tOOgLp17+pOTj
	JmBWDum8AbZ2J6TkVoNHMx/5FOgHtwSSI9dctyLg1yfxPZuI0J5gHGW3UBRrMI5D81rPd6nkd0A
	ME9z4Cbw5NlkYLi7vAFtaEvwWWjW1khcA/0skE0sU339gc6j73FHrj9Ar
X-Received: by 2002:a05:6820:341c:20b0:717:da:ba2f with SMTP id
 006d021491bc7-73ac62a34abmr3321929eaf.49.1798031564482; Wed, 23 Dec 2026
 05:12:44 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 05:12:44 -0800
In-Reply-To: <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
		 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
	 <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
	 <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com> <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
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
Date: Wed, 23 Dec 2026 05:12:44 -0800
X-Gm-Features: Aa3M54qQmCWQkQ1wxMvOFkOQiGb6Ckl4vwVd20NrOVN49HubTZcekJv9-ImBV5s
Message-ID: <CANiBRxdxe7OSKOeyyK2NCR-jWpgRL5xWtQnoJvWhQX7QhdJW9w@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
To: andre.draszik@linaro.org
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org, 
	broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andr=C3=A9,

On Tue, 2026-12-22 at 17:12 +0000, Andr=C3=A9 Draszik wrote:
> I'd prefer adding a regmap_irq_chip for S2MPB02 in sec-irq.c to match
> the other Samsung PMICs rather than special-casing it together with
> S2DOS05 (which has no interrupt support at all).
>
> Both S2MPU02 (regulator child only) and S2MPG11 (no child consuming a
> PMIC IRQ) already register their regmap_irq_chip in sec-irq.c even
> without an active consumer. That way:
>
> - With 'interrupts' in DT: regmap_add_irq_chip() masks the
>   interrupts in INT1M at probe and avoids potential spurious
>   interrupts.
>   For the remaining undocumented bits in INT1/INT1M, you can add an
>   _UNUSED entry covering the rest of the register (similar to
>   S2MPG10_COMMON_IRQ_UNUSED / S2MPG11_COMMON_IRQ_UNUSED) so all 8
>   bits get masked.
> - Without 'interrupts' in DT: sec_irq_init() already returns NULL
>   without requesting an IRQ (and with your patch 1, suspend/resume
>   won't touch it).
> - Future child drivers (like the flash LED) get the IRQ domain
>   without needing another MFD change.
>
> Marking INT1 (0x01) as precious in s2mpb02_regmap_config (and INT1M
> as non-volatile if cached) does make sense.

That makes sense, and I have updated my local v5 draft accordingly:
adding s2mpb02_irq_chip in sec-irq.c with S2MPB02_IRQ_IRLED_END
(BIT(5)) and S2MPB02_IRQ_UNUSED (GENMASK(7, 6) | GENMASK(4, 0)),
marking INT1 (0x01) precious, and keeping INT1M (0x02) non-volatile
under REGCACHE_FLAT_S.

I also checked INT1M on an SM-G9209 (Exynos7420) board: its boot
value is 0xdf (bit 5 unmasked, matching the remaining 7 bits), and
masking it to 0xff works cleanly without affecting the regulator rails.

One small detail: since INT1 is clear-on-read in Samsung's vendor
driver (so ack_base is omitted), would you prefer setting
.init_ack_masked =3D true on s2mpb02_irq_chip so regmap_add_irq_chip()
performs one initial read of INT1 to clear any bootloader-latched
status, or keeping it omitted to match s2mpg10/s2mpg11?

I'll hold v5 until the rest of the review comments settle so we don't
reroll too quickly.

Best regards,
Jiang Tianyou
