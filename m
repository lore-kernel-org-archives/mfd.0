Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797508077;
	b=Ph/8Kf0D5ZNm5JupjtBKY25jlw2G8J4wjNJBXA/CSPeiH2Ds0C97b/2OPBvn7NuDMVqD
	 lcXJPNT5nnVQaR6aay5j6Cht9ya/m6ZK/Zp/BR3TMWGTn+GVyBIRMNfBR5UEQ88li5HgI
	 vcv3vInIaLUZCAJDgVtS3xG8N4hZ7qUyJGshXKOHoy+mRHCVrqiCSsLFFcAVJOCQsXEQd
	 fYXQsObYPAPwsMFt9U3bgz6WyunLGvwd2yccwKw6rltGPHiaJEe+JHlk6o51ucF2AoR8e
	 B3UGYnWsfYsIdq0iIsABa0TpkTVtsAgJdSSJOqf1WO3lLjDJun8OQ6tyNlBk+hQty+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qb6AP7OrukXC4irGdFGeZwxtcyngumHcVdHsP9naZIE=;
	b=JUJiesbYne/U00DT2V8euCUEE4tuA1m1fgCov9XImwBvV13IP9qjEISidmH1TmF+FEH6
	 hZnYLE8gV+aoWSyXc2Msxs0wDmhw+PbQecdQW/YvVGuUvWEP9Hb2biMOPTJzMzZdBw1hk
	 ZCvxUEvDTY1LRO1NjeXPHTctXP+tfB407FcFtGWdjlafD7mEfKfxst2NXIGQowvvHqlop
	 NvovgPUlYQRnTN1DzIFL7PZp8Fy0L7M3f3wps7e822Xue/sKNPEOjZOBtDbRNa0Nhf53U
	 jm8Y2yd90qfVBnUw3ukclVGtv6IePm2ELoo9WHrQXs2phxG4E75BHMAFn/W0lBYoXgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYF6j0vC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B21A606A333
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 11:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B21A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYF6j0vC
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so445417e87.3
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 03:47:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797508075; cv=none;
        d=google.com; s=arc-20260327;
        b=ZDQljXoW8RBUdz1q2gRyoAl1wNP7SwwbchYKFv6gZ8EoU6ftQLDe31sIrtKBRi/JOp
         M5n3VnzPtl7LAdnYsxYpwf651iar0ToqGINa+RlWVQ+N7rrD0pGo2SJvocOXUZ+U4eg3
         xlQf7OgKugE4tmUqY8hz6PjRVxrFXGPdwF/K6JJAUVG+zVqTs5o9YY2QV0p7gfF8NbB2
         mVnPwKB9KJhfNT5CyBOm/Byq975sT83WBEB5uKraFFF/KhW0FAj/WAKBzTeRDphDpSMq
         cOzqTwuQWHwDtnsD6L8BxgBKTG3058zFsPkrSk8S12GvVQTW4YT1B/KbbPFU2y2VOJAo
         KVSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qb6AP7OrukXC4irGdFGeZwxtcyngumHcVdHsP9naZIE=;
        fh=0dNoqh6zL/4wOmXIkJgi8C4epUDbB2rQRO13m7aUTbw=;
        b=DtGSwO9AJnDgWgYc79PGof3gEV3MWyZmSl1R2ZMs/q2yZZ+Yl9MRXCzBDzXa0qLzOx
         pekEGf4qyyz82zAunKidsb5s+zGH4zZaZdTUZuA8Qh/MEs4Zzw8/HiWfvWEA7CRgoGew
         GC3pMHU6HJtyP2vjrIHSOPF6octBJrPit/mVCuJnH6JFBhRedOp4CNUDDviZYRqMlr85
         GAUG89z+uSOyAWapF/f66t1r1rehhJtQDZGJ6FFV4/1LxXiG7XloChrNoKE3jTyOpIdY
         hKOyslzLIsUeDqcUa+5GO8rIWhBOfkCMXbftbg5xb+0HOJvDxiNJdf4Fv5PCYNfc8EC/
         T5wA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508075; x=1798112875; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qb6AP7OrukXC4irGdFGeZwxtcyngumHcVdHsP9naZIE=;
        b=EYF6j0vCbE0ZasktgzRUyGN0nQqfQQsgPrK9SdpJYb/Sv9PMRULxyHhdtpa4gnYHT3
         TEQbJ7gNSSrypKcfgq8NJ3F5gDkkHRypvBIkRUzqs3nMShc2/jwIztYGnJ2YVubrb0F0
         aU4C0e80Fw1iyLQYjDc05ko/40c+S8YzYXqq6sNiSKBKyTZiPK2tMRRT5/0PzfhQn73R
         1AvmBdsJ1f/cY80HABv63UIwiBvTi1h48QGy386lZ7k5cMz36B0AKpm5ZFvV6PEsuFN9
         Ye3WgH/30Y0UGacsIRtCIuaUHQC84DtGZrC2fls8t5J8SfCsuhkHqOzHgAzUCQgW4qBE
         I7qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508075; x=1798112875;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qb6AP7OrukXC4irGdFGeZwxtcyngumHcVdHsP9naZIE=;
        b=1POHtg7+9yYamVdnF1HzJjLjAT4BPJaH1HI4/ngicEzFpeFsuRGdwZO3jYcPNuUfQc
         /BR+THpdrlTsz25Rki+bBs641XlTsgkBf4BURayR2a+B/tOTPUwsGqUL9womOx7FjEtL
         e7SINONxMcduQZc6f66nwx5SIQBPVsSg/Y5UH5rgCL+cIs1O1YfyDnEWAEzAqEuPediY
         vDigJeKz81olGwgRNPJvepwhLnAwDJC9Az+BuVNyVxDeMb5GQxNGobuOIhUSHEyvBcu3
         Fs15SlsGiDl6HDWeZZYiFuVby6pxtk4n4uV59FViJNdedTn+w5aRTMNcGDh2JX4TjXI2
         uYLg==
X-Forwarded-Encrypted: i=1; AL+hErGcNnKV4nr6y+2ZMKATyAvWK1K4l6TiMJDv8zHEEMxWB71liKow433MedQwb9ohAEyJ7Vg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEJCFpdpci5dcOvzrtrL2BxQU3lgnL7+pXgYLIoJdlceEpVBrk+
	1+NVKxK3DznR4AYn8o9X6pXYIeJ4JRKjBAAp9BeZbUz34jgKrBA7KeLtU16MyFkU6Hrz2mHhGEg
	vqv340irjUOSeyUNQTz30LA3X3GAzshntVmD4
X-Gm-Gg: AZFdTZdalmw2CHK3CtcjYts+zLG/hQrF9IL3WT5Jln9/25zpRR0a4w1HrVdElQ//As/
	+K7QphQqoUVgc4bFxCDe6ybyWSQ15VpfWl6LwLRTgG7URtLPQEi+ruf6pSqEHMkyD0Ih4skJIZe
	iBzdDXqltkj+kTNUXSdRnpTbBGvU/lY0c76DBDeGbRqO1wJaa5GESEjaJthPgDcKbmg7IEIQC+D
	sbnV3fwzmv4DtYcvxqBn0j4M0ueNKzdV8dpsjPi0ZuHxpmwlIC+PUrG8uR1uw+qkP5GUu6DITah
	L3EQqNi3hr3kfaEdC0S4hoq4VjKcUuJx3rh7DXYcZ3BOrJSZQWzK/PeBm60iZj3ulufn1E/C3PI
	Dyu5E6qpLbXBqCxGjZYjqwzC0r9QGtkmo73Ako3Q2hqiPDsNWHA6whYCUDyPz
X-Received: by 2002:a05:6512:3f28:b0:5c0:165:16c3 with SMTP id
 2adb3069b0e04-5c55af2c135mr452016e87.64.1797508075174; Thu, 17 Dec 2026
 03:47:55 -0800 (PST)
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
 <CANxzQdHKT3_dk0UYQ6U6ZrWUw56o9W2CY3Kufzb4YLgCqwzhbw@mail.gmail.com> <ayOy+ANCM2VyJ/qO@opensource.cirrus.com>
In-Reply-To: <ayOy+ANCM2VyJ/qO@opensource.cirrus.com>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 17 Dec 2026 08:47:16 -0300
X-Gm-Features: Aa3M54o7_3nyjX_JCUYV86TkeCnHLre6LEqYDhQm4Ht-CJBB18oarMCCZI-N0oI
Message-ID: <CANxzQdG6=Mz2VxfjbAQhdPZnnfsb3c90aLza_TjkOv+X_2JbKw@mail.gmail.com>
Subject: Re: [PATCH] mfd: madera: Assert reset when requesting the reset GPIO
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Lee Jones <lee@kernel.org>, Richard Fitzgerald <rf@opensource.cirrus.com>, 
	Nikesh Oswal <Nikesh.Oswal@cirrus.com>, linux-sound@vger.kernel.org, 
	patches@opensource.cirrus.com, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 10:01:28AM +0000, Charles Keepax wrote:
> I think all the other reset calls in the driver use raw, so I
> think this change should be fine.

Great, thanks. I'll send v2 with it.

Fabricio
