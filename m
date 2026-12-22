Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.231.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797955784;
	b=Vfg8BR+J7580OoAL5aFB7RTNgOU6rCISyjMp2JjuVaBdOfc9h3vOjxIsIqld3AcBdmZD
	 CU+ozSA/0fAFIHkp66dCS0j4YCHMErTdfPjfPCNUyY4eJsWPVifV90DgrYPQaVdys+qho
	 0SFqaiMObw0GoZ5xJmktsLIEBwxzC+DR4baJnL0r6TKATIA0J5dX7i4rl/628T5Mj3xaD
	 gG0+R4/ND7369q+kQnt3FtZI4lSFK1uPB+VsDTMvUpmcjU+ql25h1XD1F7mPKtG6rn8ts
	 sHXso/ePcXwk4mlM3XruekFHm1eBaa0d1sMpfw9a6+RbVOG3QVyRpEO9Hvv+gNgv5nQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
	b=zcj1UnZjGhvLofKqxJHysL+wnD5H3aA/FHB3Idzxrfuo1Dzu0YW7OZl2TW7BFyz6qECi
	 hsbmVh4W5xCPPvKulTiEtg7CQlK3fFBTKs7mqcy+NqGgVs4pGyor2jchO5NJl4+3hVgRf
	 EUACWuf9H9JRCc1R++nZi5cNBYBRWRLzosz8a6ZlWUqOCvH9fkllPOcZBxHRIERifUvAM
	 29mcObqiLLLSDvtwwBOEo2ybfJdWFmJNgLSH4X2vU5Xc2vyGZoOEZcS5Iesxg9VhxMz93
	 9dawUdyWV2UdjC1cXBAq3P52EgKbEtkM4jz+O8bPz536QvO6169fxjK/YiAhGlv7XAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQTF4L7M;
	arc=fail smtp.remote-ip=74.125.231.135
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com [74.125.231.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15EB5606A337
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 16:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15EB5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQTF4L7M
Received: by mail-oo2-f7.google.com with SMTP id 006d021491bc7-731e4b96d43so309674eaf.0
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 08:09:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955783; cv=none;
        d=google.com; s=arc-20260327;
        b=CWZdoqYZYpbZT7WEIYWI+f5R7PhhzmcCKJjUdn2tGbLg0gaDOeqWyR9iwUW8efZfra
         02uyG7DTVpnh1IxTYxAbX6PkoQ6ZhdlCxvpIwDdi69t35V4E9Lmae3EVTv6q4EiBUVwi
         fetKOGlFp0J2MDJmK/6jgg+7c/ewanMqXdL4/Y97DZ1EBs40rV+TpEMUIvXQCp19ZOdV
         uxx0kqKyRa9ussSN/cHApE9GpZozf/HLT4naT4zD/McvFeObxN9m/4l+Un9MAx1P9jIB
         W4RGfPKETl0TAfPvhjBOmXvCPzmtJiNRYh0DT4ERcTovUwLhNqD+F02tU9vld8lgM7uf
         YueQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
        fh=+nPPLEbXdZYykNoPAMOr5dZK76YtTGGB3kGMjTSIhDQ=;
        b=p74nAr0PnaTUWQku0aSTv9fTlLkAz9uhxWDy9121TI693MbuLHv1LHqAhaXaA5WxPM
         uGQYWYgjx0VELCWO2RjUtew8FLghzHdgD0w8iyLbMqx0gF46uD+fkq20QWcOz1NvwOpt
         pmRPfhmRvK3sFOOltYP+KC8U2i8SlDG0y469N68Ods5qiT7K8KnDAN7ZVQtZTBf9dmJ0
         iDPvWsg7fx3ohp+cJvKohXw+eEiz1skLf//l+LLwb0uHSqM48DekDmxhhseQ0zJ6lrTC
         cD6r0TYw1OPhONdAXnj/m9xWQbCkCgQpa0a4Qsq0eWVi43ts1dWHakYZ/gxnaK+pA8H5
         9bLg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955783; x=1798560583; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
        b=iQTF4L7MUytP6vD2v/WzR195cAUMT8u4BvnDpYF2GZWZsq3KldEaI8qEW/3j0C2D0g
         OEZXoPDQl9obI+3Y4TQGZOk1m8eHVqlDF9EJA5fJSiE6nbdhgYIDoG+72V6p2SPeLqgB
         ti6lHwg13/bPtJF59NHaZ+vPpTw7EWgXehgS7xGtKDwjxe5iqtcz/q+WkWkkE9/jJ4GC
         2BsJNG+8JWUZBkNKItf9VfvpkZfGZivu72SotAo11K2jexYxISue1f9wGYq3iTMovybs
         V3v4bsgIVZx0uc5hKyzbHTIuDFb4UX94pWDcjJsXeUOK4Sv5ZQm2wF21FguA8SnrFogf
         jaSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955783; x=1798560583;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
        b=c5ZbCId3mCgsPr73pbe5K00OnV6m3xmJ8DXWTk9ubT7uTIWiB7PgPvvVFqyH/vmcIG
         1PQSl0SUf5rOangjxn7sJm+YVXh6pl15S45T6iezBHbKlE0DvzX3HKRJLgqPopgXesW4
         58GYG1QJ0CzhE5mQe6yF3qZ2BBulltQCHej+eVWUuBQi8ymSCKT9pAT/vFnh95xzoaEW
         xmC0bYAeXe8Nw+gx1w7y0h/0U8merFnU6VwrfCtXwC/a93FBLc32Jl8Hr8sjdbLM/dOc
         OYfnZBp67GwFLtYN3xgVjjqduNHy6xA1xvv4KSOx/w/X4+dDIeC5MwRIQrKLKMJqinb1
         imtg==
X-Forwarded-Encrypted: i=1; AL+hErGlgIUHMG5iJ2Ym/nYPAh3jWkiwaSFv2zT3icp+Z3H2ZwvaRqjC+lNNLmn2UjKzR/vwXDE=@lists.linux.dev
X-Gm-Message-State: AB4q+uGN3l0TjVdCC7ubhxgGjB5iRbcDulBij7povxCYHZgoDHb6frpg
	5/MrzD1eSiXwMIdOq3YUVFFPYEiJaucUgXfLoJLjntQc5ahvzuOAFHIj4CAm0Xq5X/aL9N5Nlgj
	x234w1QD8Zysqmx9CPiUq7Fmule0orE8=
X-Gm-Gg: AZFdTZdio/jy90VZ/0410tsI6qSnK4oup1nC2b5BFtGC8/pf/Du01NcFvGfu2ug4QV6
	K93KTkvhoVfnkjMcIljZAeR93+hQltlZUvwZSjKzXprkcCk96vN+TJREStmCpQjvmtiEI5a1QNl
	fWMcgpJIRFnYRkPh5u0DG2xpUgqiPm+TmMX/TBBj0vACXCKIxnPGQ7CPkPmF/0OSepbO32BqXPw
	YZeF8zAOwkEJgr9yxtwIr6uvbuWin8XxnckGRwS5/7xwAsTf5aB3rrHjPisuVJZCGNcDlaneiqY
	w6zX7QJnX+lU9oRkgnLVAJb3x9SAEOn0SOaCnoG9VRWxoPD0ApnxT4G7gW7Qac9JP8ZL2q3OJEl
	+mkvZKYwo28Pdlc+hWujf9mIH0cOrh3Ybf2qOIH8xmNcoDf6a1y9WCtoKcg==
X-Received: by 2002:a05:6820:6ac3:b0:71a:fcbf:2473 with SMTP id
 006d021491bc7-73ac505d851mr1859792eaf.40.1797955783090; Tue, 22 Dec 2026
 08:09:43 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:42 -0800
In-Reply-To: <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
	 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com> <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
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
Date: Tue, 22 Dec 2026 08:09:42 -0800
X-Gm-Features: Aa3M54qkL5kwtALx36kuS4hY1UOr1W_4jV9ofooh2WW6nFXJoYMffSPTf8INfsU
Message-ID: <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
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

> are you sure you don't want interrupts?

The chip does have an interrupt. The Samsung driver maps one source,
IRLED_END, to INT1 bit 5 [1]. The regulator driver doesn't use that
event. The binding describes the interrupt line, but the only child
I register in this series is the regulator.

I'd leave the line unrequested until there's a consumer for the LED
event. In particular, the parent shouldn't disable the line during
suspend when it hasn't registered an IRQ chip.

In my held local v5 draft INT1 (0x01) is marked precious in
s2mpb02_regmap_config so incidental reads don't clear pending status.
I haven't written INT1M (0x02) yet because its reset default and
interaction with the flash LED block haven't been tested on hardware;
would you prefer masking INT1M at probe until an LED child is added?

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob=
/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/drivers/mfd/s2mpb02-irq.c#L41-L43

Best regards,
Jiang Tianyou
