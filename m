Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523335;
	b=TRaNP+3EUM1ALyX9og4QuvF8IzbSsTIQj3sSgVSOnv7H1uF6/xIwG0w53fB6tTdZ9cUC
	 68IPM+fE9OHXkwdE1ZHSeKfalGwBStXuNmeC+5C6zdCzypz5O812avQeSIfWHHIWN0r6V
	 wIvDwNij4GXDdEPtFCz4Iv5gfkcwfxPocm5PkbxCFlIYdEiv+NmVDIXTQTV8BQQ5bJzfw
	 M32o4kHOkvhecwXzF/dWWK+Hy/rryzn9QZvODz/pmUBF7aiDZO4sGY2MgpvHwp5gREQX8
	 0CFEH0601/AR51L/Z6aFwP2xANrb59ehJoU+vtSBTIIOosbNt0Zu8AGBXzBxznzRXhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
	b=m6dK/yzmJ6/P9dsey5CbIBdWlj2orDC1NMAWTwM3X8NKDhVWKULgk9pXMh5AKYDUEsvM
	 cC++kBHwv174c8ab9NgKKWj1XNdDgkClxkcCYL09FIHKpbV3M1Vq/Z4/C8Hhcosel4Mz3
	 Db1w5FhqhFceZ2N9B5dWb0c87pNa2PoxdAc7H1pX8ceI49XgyKnOa9LePwJ+sU3F+wHHA
	 BWP7UUABYbb/1shg3qaN2h+u4rvSuRd2GqyzAqiuzuMrgpFQMxoWn80NS92Pxch1NRUm7
	 Wd2DHJDfNhdbs3Knb1hAmF6lzUeADgwZNk2JOgMQ5jb7TTrGdYghPXbbooJ2w0GAjBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WQ/9Vnnr";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0F8606A333
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 02:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B0F8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQ/9Vnnr
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38190551625so2680727eec.1
        for <mfd@lists.linux.dev>; Sat, 05 Dec 2026 18:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796523334; x=1797128134; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
        b=WQ/9VnnrDR4OpSikN8cFZmVilOxzLjXhMgSr4eqOyMy3zKhzvfIPJXdI7aOciQvf0W
         58LrZdwlW54IDJ+20zKx5xwPyjIJMd1V6zP/AG3oA2mK3n4cN6/VA92YDih+3LMox3l1
         g06A7Nj6iVjGRNoIZCLWz1/CBNLPcUnj9MO885td47Q+anuwzusw2p0KB+BarsKpHzfz
         Dtlvuk7i+/fDG2B/rDWuYi1MWDt9n2Iv+dnrh1OygPxaX3u9nhc3m7GFtZNxHieJDLwp
         5OOucgY8Igdahsk+flWA5Uyt/9FOfoejwyPx1Pw4zBbUOoXve6oUBoSv9rVnH7FtGayX
         Fcig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523334; x=1797128134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
        b=IsKqnZMyBbxG8++PItrmMXwCSuZZWmYYRH5Zb0lCZF7PrPzNbpGxYSwvuihZ60u8nt
         jVvszT00FSLyqGEk8qg3lIZIUHumM7EevGG4n/j/bbFSgm8jPAFhVU2v/Y1kiwh2Wij4
         oSEQinaSh04AqHppkTmCYagPd+51RJtp5gBdFyNZWhBMqw1C0HY8KpknWwwPSdZm9GaQ
         UqijViISJPAXgRI+2QqDXBV7Ue0VhBNdxXT6VeCXWTjHN5yMCVmqaRyioQlZUgICMhmx
         VN96yRCfojStNw3Zg+l2TAUY12KsZilSfoVQc+tRVi+RuYeg2rfVOChWi7T2Dq82ESk/
         o9Uw==
X-Forwarded-Encrypted: i=1; AL+hErHpmGPs7MTnvZS+ntFIcX2MDgfPm4EScGkpWYpMNJAW68X94XrdJ8KtkEYZRSHq1CXASvg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEbAGlVX2Uny2abQ8rZ24iuGryI984i6rCGg67IDBVQgqPVu8W4
	2ND16MP65y6qW7+iqDvrlzzuyNoNCOozU0uZLmREICkX85lXp2Zk2L4=
X-Gm-Gg: AZFdTZdWthYPNuTwunFxbxz4QiU7mMLzkE1eyK0f7t3AWrMypzP3Dx45CYQwHGzCy4m
	9BRnzAIs76/4kfPCyo+U7d0TKNSEtp/6ILz7dsymCwfdzILbVnhk3zFy/YvSBhIkwyiHu7qgAPH
	AEw4hfeGJJPqiZH4pBfUaOrLAiya/4E2HhZ7v+2gRxv713mtN270T5BcN2P/kcUJa2diNTAtvj3
	ndpu0ZxHNH5TrHIeI1kXx28as/GIV/nhwuTY17XfsQ+H7Ia88m93m0+fcE+bm9BwiGfVq9TjH3K
	K9SPHN8f6sWuPvikrNcJnPNzInlLA8jJSS7ce4NwHO+ieBjhdvKpST17PplGQL45UNyVoFwxEn9
	mNgNUzOC3Vos9LcDXPhfdkFu+vdDJ0v/tR3ueVPLC0Q8jcR0kpecbdddjVtezV+fu2Dhb3fW5pT
	mlvyeJx4VMpRfsBZPVeNV5pqCOvfP+hVlUh9NOL++ff5jQNFhnnu3U+hY8u6BbkxwTT62wAEvR8
	declRemT8+xvvG8QMN2KqEUTKEcXocKgcUrpbEUbb0K8IHE4Jc4WrKCX7N4EPayw1cSQ6ws4Ohi
	YwbXce5Ihj87o/3tLQ1QqpNP+i/OxFrzRr/LmbhDGdo1+Pm4CqIbCyF5KP+7H0g=
X-Received: by 2002:a05:7300:ac82:b0:386:b621:d8ec with SMTP id 5a478bee46e88-3875218f90fmr8161032eec.19.1796523334091;
        Sat, 05 Dec 2026 18:15:34 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([117.99.50.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm28483047eec.0.2026.12.05.18.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:15:33 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: linusw@kernel.org
Cc: andy@kernel.org,
	antoniu.miclaus@analog.com,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	j@jannau.net,
	jic23@kernel.org,
	lenb@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	neal@gompa.dev,
	nuno.sa@analog.com,
	pv4k@odayny.com,
	rafael@kernel.org,
	sven@kernel.org,
	x86@kernel.org
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
Date: Sat,  5 Dec 2026 21:15:22 -0500
Message-ID: <20261206021522.5225-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
References: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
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

> I see there is a precedent for free-fall and shock detection being reported
> like this in the ADXL372 driver.
> 
> Still I'm a bit confused: is it *crystal clear* to a userspace consumer what is
> going on here?
> 
> Have you (or anyone else...) considered just adding IIO_MOD_FREE_FALL
> and IIO_MOD_SHOCK_IMPACT? Wouldn't that be easier to understand
> that this dubious use of IIO_MOD_X_AND_Y_AND_Z and
> IIO_MOD_X_OR_Y_OR_Z?
> 
> (Really a Jonathan question but I wanna raise it, perhaps existing
> drivers like ADXL372 would need to be changed because two wrongs
> don't make one right.)
> 
> The orientation thingy I don't fully understand, we usually deduce orientation
> from gravity and a mount matrix translating it such that you can see what
> way is "down".
> 
> Yours,
> Linus Walleij

I did some variations of what you're suggesting in the previous version of the driver:

https://lore.kernel.org/all/20261029085504.3547-6-atharvatiwarilinuxdev@gmail.com/

But Jonathan said that I should use IIO_MOD_X_AND_Y_AND_Z instead of custom interrupts, so I removed it.

And as for your orientation question, I can't really tell you because I don't know either.
The names were taken directly from the macOS driver,
and when testing I wasn't able to get an orientation interrupt at all,
so I can't really tell what it means.
