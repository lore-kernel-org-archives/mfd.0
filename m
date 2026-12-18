Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577800;
	b=mFzpsgFaWHTc4XxYvS9olPyOlZIFPZUJ85sCO3Mz0VgrZiV290zvEimf7riop7rYty9l
	 CMi86VlAt6FodMfzDO2o5K/GAmLlAhpyrr7bRJgZRmKdhvFAfVLP/2TEVwQxNXX7W6GRm
	 8/KGhyhNFaxoS0j+IreSD24zLYaHdY+IkPuoOM1qovEyj6we4AeqLfDAOKOeZ7jMlaUWs
	 eh17STSXiEWqeo1A1hkEDvrnlslvN+uzPsuQ5XvCX4StG2Smz6zGTelKtrhMUziXwroUI
	 XRgUoLKJgXTsHxPW64pR9Ievk9XWKaoByWBlMyN6HOeB9tbeUwgd3efxWZbN9HaIb/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=YBiIovPTYRaet4c8ThS7Ou7KjOeY0o9cRXlZBmyMGJY=;
	b=2EnacZ6pHL0NptUIKr74bswBfF20Fvnw4VIGlklb+/NbuNaaiqmRqkAGgHRzrPCprwFX
	 oK5MjC7moWjf0Yu20hgOfzvJialnxRG2b4pwwA7uiH+nqSxmDTT3m2GS7zo+odnvfAnbA
	 iu90faMZ0Xn2zigbJl94wOXZLEOnaw1dN8hAOqGlO02gdJgZPraxEsC7TUlVuup9DOpCe
	 A8M/7h9z9ms4Xm1if7hCqTJeefZHnQqhUElWondfW36x71pKFeVuozLHVC7rnXOg2XMHE
	 GoAconjP9uPeENrUejlvjbovV4c5bvjXPNajOUIaB3KUCpJEDHiujZni3hrN7SNJ/4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iHSb7o0S;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D9F606A332
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8D9F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iHSb7o0S
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so13735295e9.2
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 23:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797577798; x=1798182598; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YBiIovPTYRaet4c8ThS7Ou7KjOeY0o9cRXlZBmyMGJY=;
        b=iHSb7o0S66JaRVfgI6vZllMCphohr4Q1TB1huMYV3mnVg16X/jGD/WUPwlmvyzpk57
         eV39WDjHED5DVZkmPVVmmQro6XL3BzwVhIV8SGWqjjp0b7EA0aYRAE+ujqxRpjBPggk2
         KMTpKvVyP8DzxF3bRo0fi/hfFwokSuU/uCNxY/cjxG2puRSNDn9JOqBMqGp9ZGuY1GLc
         HB4DCkndqT5CihEe2teFCT+g3AohZh9mLM/t8GdOq2TbSV/7n4sybr4U9QWCm9xKARuW
         REImSm5Tqg1oFWrxcDVCY93GUZuEEKiHPNwM58YKTotkCoJrYtef9a/zBlmp3a0xtuKy
         fe4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577798; x=1798182598;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBiIovPTYRaet4c8ThS7Ou7KjOeY0o9cRXlZBmyMGJY=;
        b=ODf7pogKIdZYlhrYdmWpLZmC+i25kdPQC0eLOJAgRGh/Di0UiviovB7u3hFtCk1ykZ
         Quw5MC81aYEwV30Tg5nhCk7a7JzQAk5Bee/pUvar4rEfdXHvpQxNAXeJjtY/x8H/JuN5
         TReGc9vHl3gbMQ8FhAgMI8yKoPp7B9Wcxf894mmKyj/ENITW9oprXVXnesUDYI8WTPUV
         t69eAuNlPKiQ3sShvrwgFRZVEjhCHzNvqnCTx+ff7tknBfmgSVmsMr1qYk2cpgetabn/
         juUT3p1n+zT2umWpGSfu2Gq8vwaxtqK+IOBAYDAJNcSvx4YhBCOislLTuq9aFSph49K+
         NEsQ==
X-Gm-Message-State: AB4q+uGQfNdrJ6up7j0Gaaa+9CPonMvfpBVugy1nh6x4roGDkginKdPt
	t5iabvvJ46U4DwvloxlTae1fO1T41n2O85E54c2PhSsa4hPIpnVqqrH7BY9rS1v1RB8=
X-Gm-Gg: AZFdTZcCBmqzu/e0VWsIpZ2eMETsxpMCh0z8GGgZEZeYV+MNVxANpa1w+MCxfshHp5H
	K35ypBIWifLy2O/kFYm2hXnwuvNh6h2l1cGVa2lWpkPkT6VXtP0LRj3JzhlCCJNUrbusy8WoJRp
	ZKSmWl53nt203RpD9WxHE7yGY/IX0SdqKPTUnmplspnYbDfGCN+ZfRmq0dN7kynae4vDCCMpYCr
	NfIkGeUvEjvyU5ZKFH2vFFc65UTB++2e9+/zOxEsL1qt2UsqiJ9f+2qj65tYSs/sHOoeIUi2/sv
	h2inQvzzbrCBBMevJqbU6PlJOf3hSP3kcOueMg6xDm4cAIKZRZW80RZCJhNJkqZqhl5+ythcyiK
	ig3/KpW/g9Iof0uJwJpzoFMUFpsxX4yDVVMrBAsDpftJO1YP8RSMFk75vAq3SlEiiVD40Scbt9d
	09/0LJsbdQUNKM2ug7GRAIUuye6j4DrGdRxYCTf1t000EPBrZ3Cpxd/vHb8DDUJlZLaOmhF2XEo
	JuiKqd9A9r81TcL2qPinD6a5zNjyNgUxBqZA/V7PdnDz4dp78B9UYq8V2Pf3kbG6Z5LdNzF4CNX
	TSONcqauBxHvga0oKV90PIiV21c/yOrzWoSdxtVbW3EXmmRVR19/WoU=
X-Received: by 2002:a05:600c:8b09:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bd9e0dc0cdmr70750765e9.32.1797577798033;
        Thu, 17 Dec 2026 23:09:58 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ae2b32sm28950535e9.4.2026.12.17.23.09.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:09:57 -0800 (PST)
Message-ID: <4cd0a00d88b4de55304c3471abd9e1c8c25d8f09.camel@linaro.org>
Subject: Re: [PATCH v2 00/18] iio: adc: add Samsung S2MPG10/S2MPG11 power
 meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: mfd@lists.linux.dev, lee@kernel.org
Date: Fri, 18 Dec 2026 07:10:39 +0000
In-Reply-To: <sashiko-outbox-276349@kernel.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
	 <sashiko-outbox-276349@kernel.org>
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

Hi,

On Thu, 2026-12-17 at 22:48 +0000, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 18-patch series:
>=20
> - Patches 1-6, 10, 13, and 15-18: no issues found.
> - Patch 7 ("iio: adc: s2mpg10-meter: add external shunt channels"): 1
> =C2=A0 potential issue (1 Medium)
> - Patch 8 ("iio: adc: s2mpg10-meter: apply DSM offset trim worka..."): 1
> =C2=A0 potential issue (1 Medium)
> - Patch 9 ("iio: adc: s2mpg10-meter: add sampling frequency control"): 1
> =C2=A0 potential issue (1 Low)
> - Patch 11 ("iio: adc: s2mpg10-meter: add accumulated energy chan..."):
> =C2=A0 1 potential issue (1 High)
> - Patch 12 ("iio: adc: s2mpg10-meter: add suspend and resume support"):
> =C2=A0 2 potential issues (2 High)
> - Patch 14 ("iio: adc: s2mpg10-meter: add S2MPG11 support"): 2 potential
> =C2=A0 issues (2 High)
>=20
> Detailed reviews have been sent as separate replies to patches 7-9, 11,
> 12, and 14.

These break down into three categories, and two are covered by the=20
separate sec-acpm MFD prerequisite series referenced as [2] in the
cover letter:
  https://lore.kernel.org/r/20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linar=
o.org

1. cache poisoning, CTRL2 is non-volatiloe (patches 8, 11, 12 a&b,
   14 a&b):
  * patch 8 (medium): failed DSM trim write poisons REGCACHE_FLAT
    =E2=86=92 fixed by REGCACHE_FLAT_S.
  * patches 11, 12, 14 (high): non-volatile METER_CTRL2 breaks
    s2mpg10_meter_latch() =E2=86=92 fixed by marking METER_CTRL2 volatile.
  * patches 12, 14 (high): regcache_drop_region() returns -EINVAL
    on REGCACHE_FLAT =E2=86=92 fixed by REGCACHE_FLAT_S.

2. updates bypass ACPM masked RMW when non-volatile (patches 7, 12, 14):
  * METER_CTRL2 is volatile already with the fixes above

  * METER_CTRL1 (0x00) is still cached: any future Linux NTC driver will
    share the same meter regmap (so Linux-side NTC_SAMP_RATE updates are
    preserved), and only ACPM firmware changing NTC_SAMP_RATE behind
    Linux's back after probe would be clobbered. I have no reason to
    believe that that's the case at this stage. If the firmware turns out
    to modify NTC_SAMP_RATE at runtime, METER_CTRL1 can be marked volatile
    in the future in sec-acpm as well

3. torn snapshot of st->int_rate and st->ext_rate (patch 9)
  * valid concern, but
  * the torn snapshot only occurs on concurrent writes to both rate domains
    during a read, if preempted across two separate concurrent sysfs writes

Cheers,
Andr=C3=A9

