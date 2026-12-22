Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955690;
	b=2uMe//DWnUeSfFNDEct8cKR6mLM2vHjU7O53FvoLPDdU+7NPDdBq3fBXam0Eefn6+4Pq
	 A8AMMDOLdTDBw6WxY8Kcs7gyeyUmcrGGRnqrzejEKP9NLBso+X69HjIWUS6+v3AIYJQ1l
	 JGcIqE/qnP8p/xOHOdCKokcu7NGi/tkR1A9lvOlbRSo307oU4tqfhXeitwmzKwoFHuhPq
	 gd9BmGXZAxRjFYhtqQz5jTLoZOvLmYgnJNY7pwFWMDC5IVXNTzEoU6jL/W9gGnQlKa9y3
	 URQWjVfnAwMZcmFM8Q9ZFqBDmEzy/qcJmUSlr3icYO0qrACZvHEj0CLulYN+z513AtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
	b=AtP84g763cTcqVlOY3vWD3jxN1w30InqRGln0onRyjPE1rQ+glwkf6q3V9pi0eTB/BZ2
	 AJXa8DJuqvByrDqm8326EH6ZimYWsbZi7if0IvjkkorgSmU8TG+8MytSi3s5PlTPTIWSp
	 PbrFgbDn/cyjOu/DAg7ke8kKewmOQBJVOmRXUBYibYGstmYEDWJGCcmiEMwmmtQDtX/kR
	 ytpqP1D8Zn4MRDXDNuvE3E/iIRYp3j1gVQrQkF9sh5s8BqJc774Kgf1KB4DF8i3tDWFo+
	 mgTvR+31qq9slDG2EdXZ+ee+uAa6pFfU0tqAZlRHa44CyFSFjZI4YQRP6ffQKB1dtAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXHYIA3M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.75
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F030606A31A
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 16:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F030606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXHYIA3M
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-50b8c73eb35so340670fac.0
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 08:08:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955689; cv=none;
        d=google.com; s=arc-20260327;
        b=NrvLReDagYzCM1KnLqgciJk1D0J/LnMVVpctud25Te1tKcFyuklpMHkFVn9jibJU0J
         JvzLpkS/rMuiE3a2HB2mQ/LNp0ifLpPKegZmEc1t1g49I/igGIt+WsUkqe/9zXsxijHK
         ALEHFxX/qpahqp760sQLoxv7Fe1UEitsB0JpVXtmRAaHd4MONN8EymPkZNjsOdufSVjQ
         u03Ga92eusoiMsnc9vpIHNMZ1vyL7sJxqvmyYrtvPa8IEKlOPypz/EHM+HDPECterhgD
         N5HiW7WUqGtIymTROnkAzzU22Nyp2FgGLnX+REDI3cY5+SSeHXmefACvLNXPGIaHLlcu
         tUbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
        fh=KqET59PeX7zFDLzXAy+mnU/QTHbN0rj9burYliJXiOo=;
        b=DM/gl1OqQd0vZ1qBH8CM+LxXjLqQLqBIfNTfaYEq9WELrBR3LtDlORUIH7o/z1+WxD
         yqjofGfF2wabGP7f6vmd0aVjBGQOu8dGRv4P+rAxzsPCnHjjzRCOZaF9Spg40jQcfhB5
         lEzvaVkPoiGwkwPkut/xGD8EHQOoW+WAPYU/ZNgEPRQTFW6rbtRO6cCkxhL0Ft+jyTiv
         fk8gMmybTaGoaPjBsbTIN0r3/u2uI+5CvmAi/C1ODfEyUB4VatEs79iRmR198QCdYKSV
         /9F9vG0G004ExvQT9/scLHcV93ZOqIttH70PN2wNProFxO3fRdQu8cm8hC2Ex0SiM3h1
         F0bg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955689; x=1798560489; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
        b=rXHYIA3MKZn+L7Eg8SyArGYjp8Bs1BoyptgQIct1hs7S2eLz9uCVeoaM3eaRKreBQO
         tJLLgokbGHJYmJUGhz+S7698DVO6e/l3zuzA+u0QkaJH1AyUNWx1PV/BUm2QDzJ70JXD
         BfmwWYBOyX5I3jm6+oyAGekrGT9+M2+SUNygzm2z4om6649x9f9I5FOl7nwrhUKYfl4/
         fTONFFW+CZ1436XapQMwNrZ5NzYA3mCmcr6Kob+Oi5MIUn4Q7d8ncV0DAM1y1uijDtNN
         W9A+0Qj22mzzCuNGzmEBc/HggnAezfOwRbjsqgg+lsMHzZflP9OFGs8vNSZQZXY34ZWp
         rmiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955689; x=1798560489;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
        b=poJp9HbYwDulZ6O2bgMSa/1fpOufS6tprbJUsk6s8v7TpTCFdasFJcWcE34xYkiHzD
         Um5NdIJ0tgEwJbwI7pPCPl7hWbfDOur+XA/uh9obMss7OIbYzKgRYUYXmyJUV4nM/LJb
         LSgpr6N6opNExoUI64mC2WPj5NAhLHmIAIV3a44k+3wsQeBUUXijI4T9zOsB/YV6+561
         UXy99wgUUcmEx6TbXdfETfNzT3EgNhp2xePKbRBi7d3415sFI8dhr4vGoYxcvo+zpw/N
         U+7d7/QeXVRkyn0Lko77BXSi6iKb1EEFIxK2553WZLaBvzt7qxVH3DlVCuJNk2CB3Wxt
         c1Mw==
X-Forwarded-Encrypted: i=1; AL+hErH/+ufe1gnXoavCOwUVrHAXtExks2tTUqAMy0Hh3/rU2KB2LFyj2uMOWWxcv4Ch4u5vvR4=@lists.linux.dev
X-Gm-Message-State: AB4q+uF4IDYRemmEW0kqZFFAJs5BKKD1WSmxYwOOb4/h9eJsPWxFbpyK
	ukOeknKYmLalbMF0ZxCuVjd4W5eW+CwR6J1HZo+TSa5OdfK2/hTKvGEFuo0Os5hdhVNNxiiYbAt
	GTmgf3wc5tsH7X2yMSeGdhcxOLbESVXI=
X-Gm-Gg: AZFdTZfyyID8eIul4UnqzGg5UjAtx26Nb0OGNQsXPC6fgA6l48ciwLbz8TJG/iZ+Ak/
	PIkx6osI42J4gKwM6cxmN7cgYheKMSicXvdRQgJt5j52L9QgYZEzkEroUBAQ+tsQkUHgn4H9RTp
	eXQ69VRkqp6yFUlXxfoa8eLYUNIXQbPbwAuOHYMTCycUHwuGx0GuK6Up0Ge2ukaio26VWFun7p+
	V+ZiI1C1FV/7fn6VEd/8E7vgDpxg9bmE8joWWSc1EaP5llnvcI0z2iy/8+IAx4HKW+7VrhZUx0Z
	LvBvm6qhWE7gj2XrW1OjXQWtBp0v016UfW8TM+R+ZsEKFhr4PyRdSDMjNqRxjIZvV8mgOR4QQeM
	HLqvZATCF42nz2z1y9SszVEu6Eri62gULhABFVxEHvj1vHqOpY1nfGEsl
X-Received: by 2002:a05:6870:5cc7:b0:519:8e28:1dee with SMTP id
 586e51a60fabf-51a71ae233dmr2222272fac.3.1797955689512; Tue, 22 Dec 2026
 08:08:09 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:08:08 -0800
In-Reply-To: <20261221-debonair-voracious-guppy-3f323f@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-1-98160fd7eabf@gmail.com> <20261221-debonair-voracious-guppy-3f323f@quoll>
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
Date: Tue, 22 Dec 2026 08:08:08 -0800
X-Gm-Features: Aa3M54oodZfcg-Bymlj7d9qYsrfYF2vNRkCkj38gfzrLZQGhm_KzvNIR6vj70OY
Message-ID: <CANiBRxf_CsJNT5==gTqA3hzzvgBR=RkFC_=iLC1UXVnu_y1n=w@mail.gmail.com>
Subject: Re: [PATCH v3 1/4] mfd: sec: Skip IRQ handling during sleep without
 an IRQ chip
To: krzk@kernel.org
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> This does not look like right commit. It did not touch the seq-irq file,
> no?

You're right that bf231e5febcf added the S2DOS05 device support
without changing sec-irq.c. I also got the no-IRQ path wrong in the
v4 commit message.

At that revision sec_irq_init() returned 0 when no IRQ was supplied.
The PM callbacks could then call disable_irq(0) and enable_irq(0).
With an IRQ supplied, S2DOS05 hit the default case and returned
-EINVAL. Only in that second case did ignoring the error matter.

> Honestly, also 360d15d6ef6f is not buggy I think because each device had
> an IRQ that time.

I went back to the tree at 360d15d6ef6f. The I2C buses were enabled
on Origen and SMDK5420, but neither the S5M8767 nor the S2MPS11 node
specified an interrupt [1][2]. irq_of_parse_and_map() returned 0 in
that case. sec_irq_init() accepted it, and the DT parser left wakeup
clear [3][4].

Before 360d15d6ef6f both calls were inside device_may_wakeup().
Moving them outside the check exposed IRQ 0 on these non-wakeup DT
paths. That's why I'd keep 360d15d6ef6f for this case and drop
bf231e5febcf. The hardware having an interrupt doesn't by itself
give the driver a mapped IRQ. This is from reading the code and
DTs. I haven't reproduced the suspend issue on a board.

In my held local v5 draft I kept Fixes: 360d15d6ef6f, dropped
bf231e5febcf, omitted child regmap IRQ resources when no IRQ domain
exists, tracked enable_irq_wake() success before calling
disable_irq_wake() on resume, and removed the three stale kernel-doc
entries in struct sec_pmic_dev.

[1] https://github.com/torvalds/linux/blob/360d15d6ef6f/arch/arm/boot/dts/exynos4412-origen.dts#L193-L206
[2] https://github.com/torvalds/linux/blob/360d15d6ef6f/arch/arm/boot/dts/exynos5420-smdk5420.dts#L161-L172
[3] https://github.com/torvalds/linux/blob/360d15d6ef6f/drivers/mfd/sec-irq.c#L350-L361
[4] https://github.com/torvalds/linux/blob/360d15d6ef6f/drivers/mfd/sec-core.c#L208-L225

Best regards,
Jiang Tianyou
