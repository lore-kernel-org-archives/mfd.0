Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577793;
	b=39j/XCMNnlrZHZFHiN9NSJGyJBbMmUg8SFUibafMfni3eU7byCjqyy5RtTjineThmiaV
	 a6NHUOYqOKc0kqhzHXjTCp5m7pnItBWYoQHDndciw2ZiZaHe+CUaYGBpf0Sf152Ua+vhs
	 wBWJ1nfsHjMSTyD16nzi1KQOdslTu/VKe7OsjqS7j0GyNi+zE+VEaxT+ekV1XYaOypL09
	 HOlq68TXGMhjF6wah6x/EJWl+3DV8iRh0pGSXrt0eiTQ0m9Gjor6LWFx3PRo1dkLem+YO
	 Rg5iFSUblT4ejWE3ZyqYBDKSfi9w9Wr+sVg12lAs+OVHLGsjgyOS1t2kL0YAmUdX/og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=8aT3XScN3vh0eRICq+kOv8ybqqrk85QbWEHh+gwlDeQ=;
	b=FfDZwznzCa2aUj6Ll5gVc8h0K462+C2qtaBYw6xWR44pP9SepnakjceEmHUoKNOsk9AC
	 I42VJsA49kxm/1WHP4DjfAICTXO6IzxXipwIuJ5XOPVhQW2MFuhUMfAFaRPMgj/zlVYI2
	 SPGmHgDhFP0rfgWwGKVCsdySG1pqs0JClAnxn82HE1iqZpxFNfYq6wJBrdqRJ/b51+U7j
	 SP1Vq5vVgkzY09SMHbYdtk90tDOZZY/i1DKrASeyLD2ZG+FzRLZhJw8uBjTs1XD20CRtn
	 /wsMyl905wromaW7YalJg6OqrYwLLrOBY3hvBcPFBWgn2UlFy/2PqxDZHyCd80VM2jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="l/zDrUkk";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52A4606A32F
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D52A4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l/zDrUkk
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so12439775e9.0
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 23:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797577786; x=1798182586; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8aT3XScN3vh0eRICq+kOv8ybqqrk85QbWEHh+gwlDeQ=;
        b=l/zDrUkkiqPeDAeeyRWE+dE5YaWW0MGpAGLlOAEadb4t6CrmjdzxZK9hRs4T4GY3BM
         jS5CvM/TwqUbXOl5bgxmsX+vp+aGOfHEM/uBBUKcKYv2G/tLrptf7iDkhXzPygrRsFrp
         c4Qx/bsvO/rd4z2LUz5z5ZqKFU9sFoUk/xsuxfAri43mlVdt2HUt9jj+INY7WjGYPmpZ
         tNgEiNUvzEg/EpkjYJlsxmuOpWnE5fwRL8wqQFi/h+l4afvAxE7sXMK7pSIN/eKUkzZ1
         Hc+L2gVCfRMJXjjc/HdWKyngMt21RqPSezGKNC73pKa8yPwt7Xv4uUDoyO8e5ZnAqhig
         nAlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577786; x=1798182586;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8aT3XScN3vh0eRICq+kOv8ybqqrk85QbWEHh+gwlDeQ=;
        b=cEiW9j9ZIPokHHh7OnsgbnAkgJfda2HNcExt6ka39n21ZtGZV1t3IqjZV5evFmXaDe
         Y7cXxJFnv6JwltUPe0JtBohQf4S2pZFPhpHMghsqG8kKARmDJrbHoRcHDIJ6tCxAP9X4
         6WoTyOd1ldFbFvOBmBfKqcHrOqPxUQA21TThSPgngVtiSG26eWuCClBFasJqlEkWJyYh
         SHM2AstniJy0xO6r4Pcz4uFNDf+FLUO1OYFnv14Hf0ze6KaUODgQsMKnrmXizgA4qO8w
         3CXREklRdFyHjvz27dM0wFBGkmIfSTAyi1ZJ7m9V1vI9/aphIm0Nql3VxLh4caNgb5An
         XXnQ==
X-Gm-Message-State: AB4q+uEew7mgMk1IT0sGbKaFHaJqFI/19fV2h0ufGm2cs/eHpaRD0va9
	LN6gQOfGDBZK+VKcSkYQu2ctkDfM9SFQUX99x4xxBFBHPfNOCTXZMqXOCy/XoL2agbRvBEV9x+u
	EdUSILMm44Q==
X-Gm-Gg: AZFdTZd2Ey6gWQ+NG/q8lFeRazLj+suM3kdCHhq9h7lUPSjQECkQT5ApIALxwgKfkTx
	G+whyJtU4q9Vk7wdwSOXm1GiZob9uCGft5DiNrbG1vrYrYVYwU3RgBwCMRjOxvMchxEZwvpl7zB
	wynQhKZlk1Rg8p9QJ2GLI511A3P6hNhmv1Qy9LAl0my1jvbZPMWH5pshr4sgRFpAIwLDqJuCezJ
	cGR0Jay7WSAqApxIpXBT1B4EI5Rui3bMzF2gft3BOXNF+fifle8x87qIQiT0TpyG16FJExSCKVY
	ForIUtJnmfjlFepEqaO4SFC0WCNQ8SGJnIEYuAILwpF4nawfkVYbW6Z2JDnijcAjM65FPNWkpcH
	9OjoY6eQPKnN8Z8GSoA/boNgPc6v1dF6bGQlJEF8pp2ljJ60FVY2XhFRISdBkCW9d27Deo/DFpr
	02VsQb6TucbkmwpfR3pPepy3UOY4J8amSXsPl/gkLa0yiFj4UQ4ViXuN3pCbKOP3eCAnyPukUbN
	vZMxqJ/CSH2vRFD0PHvpfpCnMESzUyXCCAyex2G3+tcbTrECX/cQ87JB7TJkjyS00gPi6h7eA8F
	dvPFtXYVVsVn6rXXDauC7oPcxab9e0TdZ14W+XkiIxJDVqdcLtBrMPzCDCSPVS6xU1VS9635ekL
	eUw==
X-Received: by 2002:a05:600c:4e86:b0:4bd:8168:edb5 with SMTP id 5b1f17b1804b1-4bd9e069893mr81677085e9.2.1797577786180;
        Thu, 17 Dec 2026 23:09:46 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4adeeeasm19741895e9.3.2026.12.17.23.09.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:09:45 -0800 (PST)
Message-ID: <70a8676cbfdb8a4a270340b518f1d20c7865128b.camel@linaro.org>
Subject: Re: [PATCH v2 09/18] iio: adc: s2mpg10-meter: add sampling
 frequency control
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, lee@kernel.org
Date: Fri, 18 Dec 2026 07:10:25 +0000
In-Reply-To: <sashiko-outbox-276335@kernel.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
	 <20261217-s2mpg1x-odpm-v2-9-662d53412758@linaro.org>
	 <sashiko-outbox-276335@kernel.org>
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

On Thu, 2026-12-17 at 22:42 +0000, sashiko-bot@kernel.org wrote:
>=20
> [Severity: Low]
> Can these two separate READ_ONCE() loads of st->int_rate and st->ext_rate
> produce a torn read of the effective external power sampling frequency?

This is a valid concern, but the torn snapshot only occurs on concurrent
writes to both rate domains during a read, if preempted across two separate
concurrent sysfs writes.

Anyway, I'll fix it if a v3 is necessary.

A.
