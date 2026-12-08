Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721352;
	b=3yvaLA8J3sx8Inq1rDaRwwbfPdnRjFPFt4rkIsLIlpC45241owpwICU/XKxIUPj1YSIE
	 cnRztZp8m0KkAbS+JxDD16rgJXH/h8yRFRofAwzHBMYZPTbJZlY2jAD2UXk3AygiANNmJ
	 wg7l+TQCg+9frbwJSZm0yxIPHFtasmzbhUWLXwmvXk/lkN0RChgX9xdhRZpZdjD6Ru+EV
	 R25el+AoeIZu9r43tc8G92x3oIRWvgofp4nX76DjsN2ZfN6zMoAye/2FOOOQv9noKymcM
	 OQBFc8X6OrrFqkSKXwZAwTuHhjDERjb12ivaIQcGLI1vATXCypEVWEWYT5NhOcf4O4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
	b=pAch84hMqiVbtGpxC3DKbA39p0uU7iMFj2OQcLmqEq0mA93ilj+/hdPE/LNSQLiuEMDK
	 /o7L71qHrylqNkGrmUH6DpDwHCy4tE1Y1LqG2+6osM/oeyzXRHyq8ADYxxWox25elu2rw
	 xFPdkK39X0JnmdDGs4B9LDj4xZbWDwmnzCftkXfBdjIBK4kOB7kKDg4HoxNN0YgNYbZBv
	 dgn4/JJA46BHXvo64ra+/RpeMi9ShG7eYyyoIjeTqJ/eQlgJo1nIVS9TfDYUdz0nuNPpv
	 5do9CzNXOG3RuAraWobKBvKzhUQxsFzb7S1Z/4aGlVtyr503fnYiTDSM1eUeqUe+9gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4v5+cvV;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76919606A31D
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 09:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76919606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4v5+cvV
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385c497bf94so4375528eec.1
        for <mfd@lists.linux.dev>; Tue, 08 Dec 2026 01:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721352; x=1797326152; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
        b=y4v5+cvVOjo1xe1Iv50Y/kcl+5Cm//SqPEOcgfcXGVsnWhDe+TctDegUQW5Yio/rzP
         UFcllfGgie+uSnYK4jsvHn5z0DS44NhSVAOUMhCmRDZ2uRwR8h5ZFxZKRcUlNSyMyXnz
         J2SYt4Po/IRsUUk16VhT9ZU4cZjdRJqsnRWUPLjbMrMYCfJc2cn0V55tQ7ie75uI3TvJ
         pBvkWS7cNP/JbKl1T+DiEMsBtbaDUmLIrlpXBnlDhz1dVAX3Zo+TFGXEtZWIZ2AtrSCj
         G7/KkDGsTplaGB7V5pQQOdPT1+GCw7uAjvDTLc2gnIDqvgw8B8gIE168y3+4qJzjjnz4
         SJfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721352; x=1797326152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
        b=Ygfol802GuUKmzoGAu7755TKehpzdZrTqzuwbZI6ueE78+UsRgHxrltEs2mBBpZWNs
         TtydaBwu2V6WnYutsB6I00LMaPH6YBHVrDjB6bzYj2EsuhhU7PBn2K/9DH8g+fYuDBLO
         GSjFpfj6yQg3H/dXn8NMXuZVuWR3AVvIkIHJsUFdxiEXBfKqXQqJ861rvsAxYOF9oT/r
         0zNSv8+wAZ/+sHTqSXXdgOZahPnFuc+UhOcmTB4eP3p9B/d+hTF52kn/bsyoWUZ1XEWF
         oM1OQbVsgXhyp8rAqFYMn+H6Kz9ydAJheRF/9Ju2/GIDTgaOsCRcUqDgBoABDCqjiZXp
         XSlg==
X-Forwarded-Encrypted: i=1; AL+hErGRpV8lDp6ISaoCOj9KRRyfkOSI6yIzj71K8ED8Ulv/lDJ28BTVGVNgKzoWxWCUrjZemy4=@lists.linux.dev
X-Gm-Message-State: AB4q+uECzU4JWbko6+Ud9bbAr1DtP5+bbTGVGP3jRwwzX75zUlUA+0Jj
	qtQ9/TmdAwxO9FeEJe4oJz+PrlyazOFeCZqj4s5WNdX9L174UltbMIk=
X-Gm-Gg: AZFdTZc+TBJR4+DbIuDJCJvpLnYlJEqPTYyDVDDtJp2PwB9Ku1vfqaqwpoS/dRK6V5Q
	eHcGrmvwpVdloRqydgcuB9ad4SKV1aQkknPg9Wdz1QalKH18LRD/WO0Al4lYqAsu1YPs+nAN2bD
	zqlJPS8DdUmh6RMRmvhOogVUielEn4skFz829gg30kOIJ9G2ry029m8oYj9ejJRaVQ/XgaIgvqx
	PqvV//bKqq2T3sdXwGtTDAscsPyl5gzkEoWXVzBHYwPQ79tqVKDHUfAn5ptSnlboXzbnp/tX72R
	uweXAE4EsdXxTPvLDTFAQWbh4criZSJvlLOhX3U0DFz/QcYbwthgWb3uYJW5VuKbM0U2r6OV4cy
	QiDjOfMiFD1pERPPbMjhfQOJSzI2bHliSdWe3nqZWf2opR2GAuAajrDEUl7xeemtenOhr5sJk0V
	WEE6H2FVCl9xJeJpYibkYmqVDFskjOFiHMWap+UiX1I6ToGV94xufk1NErVxCPdDRn7p3nv8/J6
	pejVgWyv0OrYS1ktfRSD5/Pk0NSA1kabmPj18HxasBa+Vb6qSYrdhsox26wCPCGUieJo1T8Q04T
	WEdcHSVGqjTWjq5mq6LC+LWMxEprjTRR2/cNU9tvHlqQ+GPoMFqWF9K+J0I1huBmtuJfoNfKFMl
	Gpe0U+dvn1FU=
X-Received: by 2002:a05:7300:430b:b0:384:988d:6ec2 with SMTP id 5a478bee46e88-387521f68dfmr21539392eec.33.1796721351362;
        Tue, 08 Dec 2026 01:15:51 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm54172712eec.28.2026.12.08.01.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:15:50 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: andy@kernel.org,
	antoniu.miclaus@analog.com,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	j@jannau.net,
	lenb@kernel.org,
	linusw@kernel.org,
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
Date: Tue,  8 Dec 2026 04:15:38 -0500
Message-ID: <20261208091538.5389-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206230741.12ba0f93@jic23-hlaptop>
References: <20261206230741.12ba0f93@jic23-hlaptop>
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

> Orientation is a less obvious fit.
       case SMC_INT_SMS_ORIENTATION:
               code = IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_OR_Z,
                                         IIO_EV_TYPE_CHANGE, IIO_EV_DIR_NONE);
               break;

> Normally that's just a course threshold on a specific accelerometer axis and
> so has a clean mapping.  Might as simple as whatever axis is normally down when
> laptop is on the desk has a reduction in magnitude to the point that some other
> axis must be 'more down'.
> 
> Do we have any info on what triggers it in this case?  A bit of experimentation
> on moving the laptop through various orientation changes might allow it
> to be figured out and perhaps we can map it to something simpler!
> 
> A directionless change event on 'something' is rather non obvious.
> 
> There are a few events that are really non obvious mappings due to complex
> maths (double tap for example) for those we have no way to describe them
> generically.
> 
> Here if we were to have an ORIENTATION event, it could mean radically different
> things on different devices, hence we need a more precise definition if possible.
> 
> Jonathan

I did not get any orientation interrupt at all, i am just as clueless as you are.
It might be that the interrupt is only available on even older macs, But I can't really
confirm, As I have no way to know.
On macOS Any SMS interrupt just notifies the AHCI driver and prints the interrupt's name as debug info

I have tried:
	- Setting the mac upside down
	- Setting the mac sideways
	- Dropping it (Created a lot of DROP interrupts and a SHOCK interrupt)

If you have any other idea's i can test that aswell.
