Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627693;
	b=zm0BSZ/v73zRMU/DvSsbHCY3LzCDVsT7Kh1DcEOqb3SSROz4yZsmj4mi+Frw1leZIRLs
	 v9j409k2pBPWheRVmw4Iz3lBHmwy7fKzbpHGISGeqFsLM3D33G3TmVC7B9tqrwM27cfN9
	 GXNjEr+KkX4Kf1abNtqCwaGRYaJskHOgsEcoekSWUCki0tnTfvIquHlg42lMFjXQPiuiN
	 CIlbkY2G9CyJ5q9z8nD5kItoFdxC7WTEG9/IiK4u6+O6QJmmXf0XCKOVxy4XsLhZfX2Mb
	 pi7dN32ZsExms7C/5apzrY54J6c5l3K3S2vfjCNzJ1TZoX1b5DHKaiwycYaCXXqcnoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+05Xrm3CEx2qGjZLeEJdjoFgWRLL9GpKaAxu4hUDDv4=;
	b=LOXRpNyUfDu8sGzFeZ5dJkh6tQ+2auU7U8tqpCn+7UTOpXbfu0is3npg9HoZrXpyWjnk
	 5uBE9IAc2cv+3MHin3m9wvCilC+vOtwRp/s4PX0QKnPgPoiJ6GJsA87DK6WTedlprLbav
	 YesKrgI8hFn8wzosKC22rmZXcQXqbOdnNR0czcLvjf6neBQsIdsU+y3mtZmkk9QcuEViO
	 FOy8ZM7eX/dVTHmRleskWKksk4vsfkI5TkCBTWlW+X0IkWe5U0Mgg38Vyk9cM+rifJ5xl
	 eaYf280NG9GQ/LeWrAHg9ZltR9JORbhHiIN87/yikfglMRk5CN2wxrrBrPbHhFycGeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WldaF5au;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC19F606A31F
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 10:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC19F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WldaF5au
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38aa42d64daso11877236eec.0
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 02:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627692; x=1799232492; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+05Xrm3CEx2qGjZLeEJdjoFgWRLL9GpKaAxu4hUDDv4=;
        b=WldaF5au2mpasGuSOW1uQqPj7jEAqrGeRxYVjBEGGti1gHoHJSJpXS5WvxM464FGEU
         HK7jp8rk5EbM1mODp2kx53mXuRZqEAxgDkhUljWG5paTni41T4Sajdped1bHXuYzQjW+
         grU+Xo4k1AE7JgfU6pmGj96VfsFsG7XfiXqZMxF0JMph1QxZLR0K/UaZSuuQN1m/FMlT
         x5wmxXGXL6AtKFVrhOCWdwsAMkBqO1mTzat5bJeyr4U/TkTCaKepUfPVblrrKr9C5pM8
         m3Hur7XdfYlTjZ276lOFRLZXbusFR1thHnh6VkwZgn9vLwSSLnJlRhexMTqknVry2Tko
         vn5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627692; x=1799232492;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+05Xrm3CEx2qGjZLeEJdjoFgWRLL9GpKaAxu4hUDDv4=;
        b=Pm4bVJWYgesaT4zzDaTv2T5MKR0sfuO4AwQ6j9XiKQoWDKCeyPYVeYGA7Pio6hrYzh
         mxO6KOuSfcP4SftrTCTywtjGYpTJa8P+k+jXFK5SkQuzuRTiLdxqzSgSvyyKqL8E/Mc1
         01w0Uao1JL9cRhCrZW/hQHznYh6xZfmg2BZCgQGUaSNFokWXMQU6nYK0jn9B8QlvavZq
         UeJY0Jh9bTni7qDTTKbTq91dDC4p0GmwD5BpM85TFxVgseTSs9jdaMmdLGi9/q93H0Rn
         F1brk0EXXZeQMXxuAxa8v9DCuToz6z3pl8fm1oafRwVN2dyw8dUQS7gVZkcQ88BYptwy
         j6PQ==
X-Forwarded-Encrypted: i=1; AL+hErE1c4JbKdXzUfnWj64a90NcdK8P3IcWNjnOP+NoF1wTPVsJ6Itgy3+biEaQdtreh6fYNfQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uFwuOxVumAz+7TPVpG/xC6PbWP/y0fika2J/jgn/KjPH+kue09f
	G+ZIXkZNQzjlBX9XAzCJzCVa/7irJMlJAw2j2YTMgU8KX8vFNqIkK4wT
X-Gm-Gg: AZFdTZfjUfF4OwMFTpGR0cjvve26b7cLguLXTRu2gU18bCxgL7/Wk6Aw/nJua0zVmLi
	XDe5teP5fCowHUnG0gpOCOrGEd6k1Cl6Ip7lMiuBV76MIC5G332MwBu8cYpL1Ngq8d+ZneZ6bEO
	85OxvXiJYcpqQ9Shj4K3nNd+ANQo1jcVIkq8KGup2b6FKwKzLVsYf1cCxCNoR0pIPgu2moWGGSj
	eVcx8udgGQ4FhHEQyEixTYtkygNEDxgJul/QKodoxWC5lCBSlYItzjSNJlKShKVvRU7htP2QTkx
	zLbY5L2ecYa4B0VCd1lgic0xEBXi7i9I/dV3PEPoQ+dH69Ea6gQ9HZ/SM83XfnR+cF2TW6pJD4h
	CZWd09c/4oY633UnqBpYh9PM24yxzAQqB55qTJaa7dSc3s06hBl1wGab5SPItGeXoOpdJZWWPgI
	Ug2M0/3saoCZIycRlHOFMcm6/qdmT7wXh42s/exlZo4srabxxC66eOPtFCdN+YvOLEyO3sgHSF9
	haAC/J8UN/+Iiee9jh1fh9IWe357N89d7W1FsdUpH06JM7Covi0D1EtUBgiWPySRvAR31mFBSwE
	yH6pPrHMQl91+YGQSYvT0JdlzQJYWqmcZT+Q0RuKJylwuo4FwzSMpVLi88EJ1VADnvogUT1QQGe
	7IhKTkuhkHn8PZagS
X-Received: by 2002:a05:701b:4506:20b0:1b7:7c3d:5521 with SMTP id a92af1059eb24-1c9b7f9c489mr25453010c88.15.1798627691699;
        Wed, 30 Dec 2026 02:48:11 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm97859539c88.7.2026.12.30.02.48.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:48:11 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jakob Unterwurzacher <jakobunt@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/4] Input: rk805-pwrkey - enable the wakeup interrupt during system suspend
Date: Wed, 30 Dec 2026 16:18:03 +0530
Message-ID: <20261230104757.11546e813e24-utsavbalar1231@gmail.com>
In-Reply-To: <7bec766f-14b1-4eac-96c7-d7f1cf38021d@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-1-cb12621c1fb4@cherry.de> <avUGEQhSKlko0Fm9@google.com> <7bec766f-14b1-4eac-96c7-d7f1cf38021d@cherry.de>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jakob,

On Fri, Nov 20, 2026 at 02:42:57PM +0100, Jakob Unterwurzacher wrote:
> With this, rk805-pwrkey can use dev_pm_set_wake_irq with no issues
> (tested on RK3588-Tiger).

Same here with the RK806 on I2C (PamirAI Lapis One, RK3576, v7.4 plus
board patches). I use what Dmitry suggested:

	err = devm_pm_set_wake_irq(&pdev->dev, fall_irq);

Without it the power key does not wake the board from s2idle, with it
two of two presses did. I have not tried deep sleep.

My tree also has IRQF_NO_SUSPEND on the i2c-rk3x interrupt, and I did not
test without that.

If v2 of the key patch still uses devm_pm_set_wake_irq(), feel free to add

Tested-by: Utsav Balar <utsavbalar1231@gmail.com> # RK3576, RK806 on I2C

Please keep me on Cc.

Thanks,
Utsav
