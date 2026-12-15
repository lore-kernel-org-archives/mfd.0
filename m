Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351041;
	b=ygMWJ29hyQCYctoazeC37KdBq2tIb+QZzjHaZC5gP3Z2xBJ0HpQkmdw8VW19Q8ejGh8l
	 zm4QioP+u1vm82olY1ci3e4mjeUGgjMK6fVg4SHVxnsKVdL655VMh7torxLwzlSO1fY4s
	 dgwwaU3AqlQMO7Kznybu8JPFRpyHlcqv0pVViI+tBfOnjBatA6kKNaLDgGPHcCn9zM6VE
	 uSxERkLW2wsKuD9f0JeWFGxnh6wnSMOVHzf1uED9Ahb+5/X0G/Toy1Il23Lqo1LDHZOvG
	 E2YidwbpBl7cYrFLBgq8NVP4Wua0a1MAHLKOn/Hw9VaYTpr0UhEGcSFB5mMf1YPxSJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fgkk2/CLraKX0mWKjvZEQ1rsiNQlOt4L4clMidTIyXw=;
	b=GTJ8vjcZPzk8woCy/wWAB2WmNW0f99bRSjFHCN000S6W+9fk8Qwu6G+i0NR/Z0O2QWpW
	 XSWJDXaZmUs4wBFDr1Rk/RmwMJaf3uFw/saDfPbv/LnczTRj5ihU9cM+cQBcI4w53EmoY
	 mdl1kkPONfYD+6f6b8V6gHWyAFY00DwOToHVxLpO5REkMjBrgAAsQ+q7Ghp0w4Jdzi9GG
	 vNnpYTqvZ6/yewXaLHreQmgerys9tYQHmDkBq14Pl+XNliRuSegYC+INdR2HzRXun7vxm
	 G8x2pWNV7XLLVUv5mR33K4p0kVy/K9EMnCpJHDdf+rt7k6Mu2qXY+Zks4xQKENGstxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T25Jntdi;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05ACF606A324
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 16:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05ACF606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T25Jntdi
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so1865757eec.1
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 08:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351040; x=1797955840; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fgkk2/CLraKX0mWKjvZEQ1rsiNQlOt4L4clMidTIyXw=;
        b=T25JntdisyLzxsPGNQLou7YTn/sprnczDwwxJhh2mmBf40BUVSKMnvNK8RjUxKXMvW
         Cjkp9+3wdBVzzte9/nqe/bwkbAogcKqRSfsRcbfVAJFKak6ogm0dLFiw32WrdeAFZyMD
         c6NxzqWHgksrxif7vpiW3cKv4CI6VI+n4bisKbJRJljPlAUAU9p4hwmVprIkTre+emYU
         F/1u7/Si/ThkeayK94rybO0BnE2jVmI45VIu8DQ9T4GWucT6B0iNv2mw7LnAC5zFxZ2e
         +SAQ0qd1UBckL1jyWYNyxmfiqe5HiqHJihkbzl19qKvW8Wt2tuTeTCQN7FJ2M5xpqnKp
         1VHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351040; x=1797955840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fgkk2/CLraKX0mWKjvZEQ1rsiNQlOt4L4clMidTIyXw=;
        b=sezJVHih2xlryCfKIyz8ksHWlO5kplh/UKAGQAY68o0s0ewrCwmmJvi/3Lv0vJHJlx
         5ZQc+/5erv6gafDPl+8gNOANshkQ4qAsQ8qV5NuzSei2A+zu5qvkMHwlnea9qelKZ4F/
         UFDb3B/SFSik8O0C5EgFf+4KGrpHn5SqVclG33Aj1Z/ogSbWPKyAXnjMNxv52Jk+IORU
         7Jfj7dSLVOs9BNRdPQhvvSxPv9AYMZM9G91ka8pLuAht4gQn4XouwCZOQYC9WYbk6d+j
         nC6MCL1qzCvvKMjCHr6H5utGYPgWjDwOn/KK/O/AXExAzdWsm9yb8y556vr60OMKDj1E
         9C+Q==
X-Forwarded-Encrypted: i=1; AL+hErEIvwJjLRpSi5cnIEmzUaVmLKuF7nMtEiY+3cdbhgkMJ6LsMWpeTVZJKBwoEXd6x2HABeE=@lists.linux.dev
X-Gm-Message-State: AB4q+uG+8uwG9LU6nbgZejZA9c36vXovldh5ZDEa1P/d3mpXiYTBQss0
	iq3AFgaByXKVuabCVGpvn3oVN3bT9QnDPm3QLJac9P3KufY9xAioKJ11
X-Gm-Gg: AZFdTZc5/fGrg5qUJsz2D660f2dJKEJ4trA3EFOqrGYJIaAtZ/SFw1Cq+N97SLmB5hA
	pVu5cWUCcWGsd6e4zlB9irJ6NekfjlG1HtX8mr+xmDMPWDdmTCpHbbB22UAMqO95vW7p45FOtZn
	LbRAZH8oXRm5+FkmxXE5Wbqty8ttq18XEF7Kfz0eGTPbfIk+Uxm+tCb+fRScw91uteIyUO72r77
	ns8bANvqKL10B543NrcP/3OPjte69wceeQV8Flmi1TzHvWvXMaUF+Jr81T9OnbncsCBh4DzYavN
	X9Rr+BVTGnfZ0kIoOVV2KgTiB/gxDgm+QB5vp3BsA7TNNuIUiI/lSWJ6j0qKPkx9bFzzhc2Xoas
	nPya72JoOO5yghC28uN4IXQga5WKLthUZKHM59HgoThU8uzBSBL8niVww+EYM0Km/SABSPjb9Sq
	s+TYH0NN0hrib2mDn2yy4dF5oowlVES1Pnc1L0pDpPft/kb1y42+SGCMHR6GWs0wrzTDgVoY3bf
	zZlikHb4Y8loIdJVF9EbxaBBh1bxeHty7M9/AkHhm46t0mTb0U/0TD2sEIviCf+miMikOYlqO2e
	HYURrwZfzanOV1qdDIw5xbnwDjZilaHGCF8zkLupIjudMCY26SlblAqOdtlwwSn/OAh3FctqX+A
	=
X-Received: by 2002:a05:7301:9c95:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-389fc90a02amr12085202eec.8.1797351038264;
        Tue, 15 Dec 2026 08:10:38 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.10.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:37 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/8] mfd: bq257xx: Add SC8886/SC8886S register and type definitions
Date: Tue, 15 Dec 2026 16:10:15 +0000
Message-ID: <20261215161023.2055073-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-4-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-4-jerrysteve1101@gmail.com>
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

Hi Jun,

On the SC8886 here the manufacturer ID also reads 0x01 (0x2e = 0x6601),
so the comment holds. The SC8886S values were not exercised. Test
details on 6/8 (RK3588 laptop, 7.4-rc6).

Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop

Thanks,
Weihong
