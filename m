Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017076;
	b=g1Ixmx8UskvDmmGkF4yW6PIocK8n8ZOrDCGSa94lQ2uMnVPzbQyEezK3x+/MgfVI8RY1
	 Xvl+aONyelPQzanE92GMSLTq3/8IhaMDUPimSGM+2Oow4QMDKBEy/5Jh3ldE+DeZZHHh1
	 RFGxt0l07TzvaDvsniQpljlaSnmKcN0jauGJHDuQcH3ofaaVri/J7qT6GS5h7j7alpGl2
	 UtE8H11dUIJ5+OI6Vvo+sP47cWQOafMFyovR3VMDck1GygsXk4JH4NJYEhqcI69AAaywF
	 1jYn7etzenRfCswQ84s/7kB38HnlBEzThps5Jm2Pn2kSnnZzrdwWn/KFUIJivcbFnrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=;
	b=JfL0hYeSLkp5ggcRCI6dplRI3E5hKjI+RN/JiVrIcUxEX3tWATuUxW/2zXtsa9lQiG0+
	 1RMfCJZVZJsxcJq0ahwDysnu4A90uj8ljZvHa6qqQXsLb5V3KGxbrhbyj3VYrvngLD8UJ
	 +FR/LjUPGyG4gxECcvzCkyktrTynaCKzEbEdaFz0NbqzCCzpByqKTsyU8gpjiJkqXZ+nT
	 2mveEs56eyCJcfOCupZlCC/gfXcayo4JCaws+moFojbD8qjnuFbXAZI1Fix0XV0KN+M+G
	 FJLPPrTLpgCdzZwfN2uNjvRoEBCY8RfVnK0NmnaT/pyWn3tQWkvsGQWefbxz06S6Aaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uPYwedRC;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6666606A333
	for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 09:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6666606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uPYwedRC
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso9613665e9.3
        for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 01:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798017074; x=1798621874; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=;
        b=uPYwedRC2NluSmwllkcFshqKBrrhCkMl4mLwo11VCLH219MKaC3wrEiqoL7Dk9M1m4
         9UIIwK0IflQVuNhQ0r+/+vzJJGFmD86C+qD7rnEjiRcHJR7Xsjb6/80awSEku5UEKi47
         RpYSIQuqXKql4PHQW+Sjguyjf3YArwLaJCq6AmnxbWrWS7qfRfYt8KtrAtt1KWNAHkud
         UaUskrVySgutWzChht8tnXFqwyyULm1Ew7utoBxt/+LS0yTLMo5t+zTbB+VIMWMumQ3/
         TavmgIPOLHjVe8M4TIxQtFx74weU/ieiPSW+GSsytXzuC7ECBZP3Wqx4U7EDAlJZ4DQy
         qGjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798017074; x=1798621874;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=;
        b=LG0eTPPs6AVexi6QuFYDVxDLi8B015jxtoS3BmEEHoXShdy/CgOCKSM2ebWp3tutL8
         cs7v281D6Ygn5i5vCizXx0IqA5r9knYiNmoy/3uVbbn+hwLNB+Dpc7m+SMDmsU2VGFpn
         r7RYn+u8LJ1wyU4TqWITuD1eBImUssCfUtrwHt3cwJbWV7tO8fwW3xRjHf3jCgGAdebD
         QuwQYYIt1jFX8z4Fu2GMjOzZZTBkXtHixRXAxuRYdsdldUv12F3oQaYlGfdpaUu9PVLt
         Gq3kHmYRb0tn8csN+HXKLCZ2D8dJeVpuqi52Q4DiSNYCBNy30Y1gQ84sYhU46yhJkROh
         eV+A==
X-Forwarded-Encrypted: i=1; AL+hErGqaQ9KDRyoDAl17VdejXi4qhTWzu6OdAj3lQAUnvaWFoyai3+wY/8tEEn/eX0iechWd2E=@lists.linux.dev
X-Gm-Message-State: AB4q+uH1tPdYI1L/Kmw6Q3/RqX9uaDjij/bTyGKX0tjd+AHeYTojxMEo
	uti4Fl+LRjmEfk238cCQdFvZY7O8RuoOZIj9zFlp+3S1q3ZuONLADNq6+zJI8H8pfAc=
X-Gm-Gg: AZFdTZf6wM2nm35/pSSCn3zHq2KNB/7r33soZRaiJ6JK/p91EhMnT6wJCDNAaD+V7Ff
	cAYatbBh6lsA0mP2NLgPce9jZi9nO6SetKTPLoF0kmqS0iDlmdqe6V+k4CuSnxnbQfL+HIqTK12
	4vICP5BuEdZ5JlYAXU+dzqfk8fsFMaOl5NojgrvFtLN5DeMeprBR+Aq3l3Fa2PirCgiKGgdhT9K
	EXuZ5/Dx8ZfCi5901XZc6dV/SKNif1GbrGRAJtuT8Su0KdcqCe/9nIT/TntocCHqkU26JhGFOzn
	WiyNTeVgbz+NNRnhfKxFrzQbRk4mPrxfvVHxrLmVtFhZoSy+GlGo4Amvt8UrfceMHZa2Qg+rO6S
	kMF2y54NnEwNJMqvOhbqw2YP7uVWngm3syJsYTUXCX1MNKVJoZ6m9T24c1j5JK1A7Bm4lUjlCT+
	6WOHjIYUc2A4/K1C/VXdHgyGJZKjaowJqk6cJHZkvdPkWw4d55EL6qF3AmdjusiyCekqDyXGDnW
	50TaZ+pFPh+YGmtfpE/0Az7tMcRIfP6sp1CRNjTDdfiG8NIMxP6nDQHiIsJBU+KLJ/Emv+sV++p
	e+z+D2srAh+zuC4VH8Ojlf/Lys8ByIZegSr3OH6yCKCGKfjdRf/4hlU=
X-Received: by 2002:a05:600c:46d0:b0:4bd:ceba:e606 with SMTP id 5b1f17b1804b1-4bdcf8d0975mr93901035e9.23.1798017074041;
        Wed, 23 Dec 2026 01:11:14 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm116187585e9.3.2026.12.23.01.11.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:11:12 -0800 (PST)
Message-ID: <97fdf54576e6a422e89432801766d0d763256fee.camel@linaro.org>
Subject: Re: [PATCH v2 00/18] iio: adc: add Samsung S2MPG10/S2MPG11 power
 meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, 	mfd@lists.linux.dev,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Conor
 Dooley	 <conor.dooley@microchip.com>, Lee Jones <lee@kernel.org>, David
 Lechner	 <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=
 <nuno.sa@analog.com>,  Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,  Peter Griffin
 <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, Alim
 Akhtar	 <alim.akhtar@samsung.com>
Date: Wed, 23 Dec 2026 09:11:59 +0000
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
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

On Thu, 2026-12-17 at 22:34 +0000, Andr=C3=A9 Draszik wrote:
> The Samsung S2MPG10 and S2MPG11 PMICs, used on Google Pixel 6 (oriole)
> and Pixel 6 Pro (raven), contain an on-chip power meter. Each PMIC
> measures the power or current of up to eight of its buck converter and
> LDO outputs, and of three external rails sensed across shunt resistors,
> using a multiplexed 12-bit ADC, and accumulates the power samples.

Andy, Jonathan, thanks for taking the time to review this series and
valuable feedback.

I plan on going through your comments in the new year.

Thanks,
Andre'
