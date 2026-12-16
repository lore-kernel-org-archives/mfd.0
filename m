Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797386068;
	b=BozrBfVW3PEFQGXvWjjBkMax5LeJ29n0RKCoWeKkzJ2/UtS2KyvCsRJXEj9uvWIgX9Qc
	 A6rMqFJ+R7YRVTe8X8sXU/taBwb4/1Jv+61SPauaQXkx9lB7JtlPwP4lbvlun3MOZs6ss
	 u8FlGD9sw3o0iyOzRSB7K4xt2GsrNaNEt93GAXuhEUU5KQeNzCt3uIJNja+LiTsHOTn+K
	 yoFbrHKajDGXw0/eEQ5kARQiER8FA8D5SK8+FZHmMNgf9QD3fWzvuTmeKMXUum8+dnu/D
	 aHvJimzE9DpK6ftnxCVW2WYVHNxrkqI1iAEgvAPq+a8QxGhIRvjLnfwiLONEwovjKOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HvXKvkClVTWhjm3v8qExTDw5yj8geCrDLXYfMVEgmjw=;
	b=sv6YpktZR28osQDhVBUQ6bNJUAx5Rg3wxk+qtFx4dw1Ijbb77mNkTeLfKVa1KQA7Cp1G
	 k0G876pWJ+X+bXE854QKdh6U8yp1qqUSbNDEcNQp5wOC7mK5ptHzBtQFtlV+grNiZUh6O
	 gEODEotuXA+eW3QFwh0tST32jmoYWiz46GUaAKLwMMTmZI2+5aWyGR+8b4esourcTcumX
	 fDvIkNnej9Ih3QAzJ42+v4k6xHEj6jKTfRb3IT1h0nn7zzEVQGTSEfv7LGOnZ4oO8L1mB
	 rl21IJ70T8yyNd8toLLVn4WPvVS+37XPQB7uFrISSQspvsz/+wbwu3+mQ3yNGc0WIQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPIe7CHP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FEEC606A31F
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 01:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FEEC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPIe7CHP
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3aff917a861so12685211fa.2
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 17:54:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797386066; cv=none;
        d=google.com; s=arc-20260327;
        b=LwcOWsZYqcZHrUNXVpAcfwSf/dezMwgFCxJIAiqBY2UZv6AJvPKyf3IDo3ZBRXzNKt
         jZHFyOLnRVx38khlDwBudwMcJZJwNJTmyR96U3eC59rXPwsoscQKa7rVwJp/7wg/kIzC
         M8B9YEm6sL7LZGmjClYFOFIte0JTPcnRl8+YLKhRispKKo5mwoptxJsi4eYszJ/HW5cn
         M65B2N8i27X3U/PWvk/aZHGc6uFyPoquFBg4GzTTfr76P9MoDHUvSDMTqqPhWCx/bKlR
         9SELjNcK0enWitmbx/amhaWuqMmNTCIhBv+UHNzvDN2kLgI373rgbTLEnz/PTHU+vcZE
         Z1fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HvXKvkClVTWhjm3v8qExTDw5yj8geCrDLXYfMVEgmjw=;
        fh=9R8vfmLvp89qiO+i/zfRUTdBmtotlDO+jF+ETWq1ECs=;
        b=WCyzRohOeK5OOVVl/xK57ROq4AxC2eHRMu4n1yLGJg9O5vaezNeyP7MOVdT/8QiIc7
         MZZG0qPFVROlduGLU8razYxoDbKRiLkhLEXmz+P/rO4sI4Z9whoD9EiwIG+y6eiHyjTI
         E6FYlp1f9TOWvweO1TP9RdNRjpsQt9ctQwCeEY4A2e3d5cP7nAWMI+IbXCWsii26eNlZ
         7IFm2XOJwcZtxYpIYALJz+g5PIkvH5aiD/U4MrR2/9NLM8ADq8jjA4Q+IzYaOPPfppj2
         GL3stnbIXhp7VZbv11GsO7nc+2Uj3BQLUnPOkFEp/l+lQ6XawIrGB9qGFAcgosSr4Zgw
         /L6w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386066; x=1797990866; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HvXKvkClVTWhjm3v8qExTDw5yj8geCrDLXYfMVEgmjw=;
        b=gPIe7CHPdo+ygSlilB44JL2jnEGQen9xKcYbNtO/rmKKv1roWhqH2uSeSjyAEHjDSi
         N/EMOirZgiQMDiSGcyeDo1uxG1SkM25zUcn5QpOZemhMDWoiq5SF62qia3FIOKTgEO3V
         mf/KLjly+FEyP/qF6GJHIolDxR43UAlZ0jpWSi9oytTI/YNKpiMhVA/1MJbbGAb7j6/2
         vsBzo9CIb6TGTTRO9e7JPWxkL18pwGFspIHZeT2EgJqWzb5L4334ehDFfDbHtuP2QNli
         Z0fM7/YkKp66untIgxgcje98uYieGKQkCLpRqrZgzY+m36Trqu8MwiRguiRK8Uk0CCXB
         lnTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386066; x=1797990866;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HvXKvkClVTWhjm3v8qExTDw5yj8geCrDLXYfMVEgmjw=;
        b=gYsTouJQkO3TU6N/7LeUwRWWwAon5tHq50jURaz5oiHLe9jM09DBRYCu++KY9nacw8
         Wg8w1mbkg5rTR/KhpVOkyl8Wo03DaMyy7AQ3y8MgvhVJB+DPODK4t0B6bDt7jXmTFnG7
         ZQXric2AHLbFvwPv4bajZKL6F7UyDOeRPxSvfuleqbM0OlNAmAD37GdTF0wqUW0QZ8hB
         MpsMHw9b/L1d6Kaci+DOZwsezz+LJj2ihbreiwclkVW93qqWuVzvHVO97sx7agAx8XuJ
         KeiA/bk8QAkCR7xbQgllUwDBx9Q/DEwB86d3QHdGRGfYqHkG5j15BAm6lkSa8bsnNAye
         HtzA==
X-Forwarded-Encrypted: i=1; AL+hErF+gMwrbpFDtR4H8APUlSgUNDXYehnE3oJUjvpuwQYsegdUYYkL/BF5phnz76UhoOiy0Sg=@lists.linux.dev
X-Gm-Message-State: AB4q+uH0mvqAdvzEfCMSZ3Cz047l0J3dPMz2XLafINg6LCQpR9E3jX73
	lQsfB62RaqnbFAdQiEpi8WpJaZxktNFhX9t/z3zpYPNBVXBc26llpyPBhRknTsPvLNyBgV/QR7I
	9HkSCRTKbAgT4XARwYSoSteYg5FisDLE=
X-Gm-Gg: AZFdTZdzXV3XwyXCyEgYwOrc2QprCDWDM9HtrslU/8PAiBnqYGmvMUGGUQSEp5rj0ZL
	VuxPZEheOYEkCRgt3dS9PxYBpfJj5iVTuJPQHo7+HLIgYM/o/fHipR9FU3/haPE0sZpmXt+VhrV
	IUU4yNA9djE0WZFdvyELQ2di4qfT+LK0Fr0rSnxttIUM9E1D4NaITycb77ecTXgxHCTskh3mKnO
	4g4MR0wl8wJVZzynqo+fRLOVYu40aNlKZgM4+AomUpPRptl7QBBmq2XQanZtJZEaqWjVHROZy4R
	DuaK5XaKGHUsPNJ4eL8NTwl3VFFJtnbaKrTp6+rHL5JCuWPAzJtPvUc4MbT1GGPTMfufMePM/Jj
	bedmdjH0AfGVCgTPU7H18RAS4AsfRpY31cEdWYSctpu62ceN8sXoX/2duzSzo
X-Received: by 2002:a05:6512:6d1:b0:5c1:56a1:9549 with SMTP id
 2adb3069b0e04-5c54bede4c0mr307745e87.11.1797386066151; Tue, 15 Dec 2026
 17:54:26 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203-madera-reset-request-v1-1-fcad9aca3996@gmail.com>
 <179681568742.43862.10317206818155894808@kernel.org> <ayFkktCytuwUnieL@opensource.cirrus.com>
In-Reply-To: <ayFkktCytuwUnieL@opensource.cirrus.com>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Tue, 15 Dec 2026 22:53:49 -0300
X-Gm-Features: Aa3M54rpcxEUR6vwo_4G-xB2NWl_dWPrk6OtgQRUa1BDVC7nPcZn-Tm3Te2mQe4
Message-ID: <CANxzQdHKT3_dk0UYQ6U6ZrWUw56o9W2CY3Kufzb4YLgCqwzhbw@mail.gmail.com>
Subject: Re: [PATCH] mfd: madera: Assert reset when requesting the reset GPIO
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Lee Jones <lee@kernel.org>, Richard Fitzgerald <rf@opensource.cirrus.com>, 
	Nikesh Oswal <Nikesh.Oswal@cirrus.com>, linux-sound@vger.kernel.org, 
	patches@opensource.cirrus.com, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

> On Tue, Dec 15, 2026 at 02:20:51PM +0000, Lee Jones wrote:
> > Would gpiod_direction_output_raw() make this cleaner?
>
> Man, I swear I looked to see if that existed :-) yeah that would
> definitely be better.

I considered it but chose gpiod_direction_output() because the raw
call does not apply the line's open-drain or bias flags, and the
driver applies them today through its GPIOD_OUT_LOW request. No
device tree in linux-next has one of these codecs, so I know of no
board that sets them.

If that is not a concern I will use it in v2.

Thanks,
Fabricio
