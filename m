Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143478;
	b=QTYzfzSF+mWESNeXIWY0cu64X+RbyX4o5GBnKyljgXkVAaBYzQLfxBSHmkJOUuBSh7/8
	 NKswzBz7x36afYdJI66kj0Dt9fhFnYKEAcM7gekXe7nV2hYbsBYER8Q83SK8+nD9LlHJj
	 3/WRJXoJ1ipobhJgRUf+VnBp/EuquHbbk7QUb1vcdAB38q4+2FGS7NktQkXbcs+NR5KLe
	 SeYFQ0iM2OqXoBkgVdRlbQNEgy6QKwwyZw+/kJCMg9SlEoIsSq0IADRffdi068Ga4UHJr
	 rDIlbm5NinI6gn9A8kOUfpC2EXd5ncl3WpFMHnwMbG0UpNWr3ImvtBHGKAr5Lp1TEfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8MLrEHFBU58UnF+3MNOfvf+Ej4yORahafY64ncuRRCE=;
	b=AXr9UAwjL9MAUwD5+K+0cIYWbjt9X39b3szgXtReBIAEcXxAb6bPMPC5ffFb7RKQwHPz
	 p0y48U/3ARTD0G+pw7mEvaLs/jQxgH4qxI1tZK9RnS1b5NlOjhhwCLE9Cbk5tdjVHWU+4
	 93+31sZiSPvEwgxzvVsOp3Cm+tlI9nEEr00auwwkYTuU6N/k+0SiVQAZVCnt+d+rF95U3
	 nRPxd2AKwnjB35w9dWyq1/9/K4Khv4yh474G3OWkud7KnlmwwHMCjPo+AhPtIvM1UKbtR
	 GprjvXq6BvW3igciDFkhutJeB9fHy9OaH6nCvGQrurjhHml8uTkW61mb1ml60Cq0mJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D+wqVTAo;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FAE606A32C
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 06:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39FAE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D+wqVTAo
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf36e63so3451458eec.0
        for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 22:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143477; x=1797748277; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8MLrEHFBU58UnF+3MNOfvf+Ej4yORahafY64ncuRRCE=;
        b=D+wqVTAoR3mW4oDD+y5QChvJSX/CfQ/GuIkRVMvd88XOnXWxnrg6nWjgQzMQT+wJuX
         Z0Vy0++vyEcS9g+nOPwZ9DHXl19J8V3ZZ5ZpYMJoOBicvnGN7OKCmdNGWJnAUKnWtmjN
         rRod5HmvUmce2jELXbZTl3EwFk0h1SYqIUlA+j+To3lQ7MmYGGTW11fyJymrZtuGJjtr
         5CQ6iVJUXzW3fJ8WH4A7xt/t9Ch9CNWJfOfX/nkRAlm0U4fbdEXcNDCspNiHN6p5I+E8
         GhH41BR98uk9sxNR0tdvybUiK5wCoP4dpS2lkVfB0niH3hjxFegbbLGJKFZuQHBzbzp9
         l4rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143477; x=1797748277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8MLrEHFBU58UnF+3MNOfvf+Ej4yORahafY64ncuRRCE=;
        b=KgGY5c6fcCXTBTuaUzf3XARSr6hdYJqm9gCR3P6+DRYkwsEU0oVW2+3ZEaGWhEaeOz
         S31YtDIZz+6aE7+TN1bgfeW1H2qyrcD3NAo9qATilmOz4MSek76DUwcONXGAvaANL7dU
         c8pW8MBFGMNXea+RfM4pdJ+qYar+F7xjAFtG8gPzN36+5UpHAJwG2ZdHPkZQeK8CSiOI
         EMmkZCYXszGeblN4aoYNzpJ9plIYoCul7SdwnGKRoj4sm9BFXDiN8j9QA+fN6wJyPaDJ
         0QC8myrupEq2ZQixqC7HVZ6VUC4AazBbUamDZlftISpXuSx16eSqmcmQErMlhcWqFIdx
         2nQA==
X-Forwarded-Encrypted: i=1; AL+hErHXXgGzJCvttfRKfb83BJ6OEfcmXZ+bmSAS44FUG/tCdRnAfvLLjdEFuw33fG811eIZbXg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEhpeKHpimaRK4WOzvx50BOjyJkGiAGQC4dEU7RvmpXCb3q6Xaq
	SZIPaopvll3O4jcG8KerSsZ4L0o++IOLhGXxQNn6qQi6SmX2qBUiPs5z
X-Gm-Gg: AZFdTZegajtY1v5Yl2bDkWvBuEhDFsyMKxDsP2fCiIL3mPliuwUxogax34b+J1cprEs
	UjrDZitYpIyDNvPrh7DbDkdgWrtl7oWTUxXCqUYU9PDj+7lOjiEslrVuh68TT0p842NNVS7lCtO
	jLtnKr/ahglu0jEIPN1tOr+u448oYaN5fIoBhE714oATdgMleV7dvJiWYqucF+49n7SVvOODWWL
	aMKPzZ8hL6Cyo3Nwvh1l43l1J5OiV4/5KoKm21d3TBwL1T3Qq62UHhuSs4WESQa/GbnwC3CAu2M
	WmhwN2heCSwVjn7812X/8IorVdQVKbZG57uQjVYJJ2RQNMUQu7gccF7mvUw8+nrn9+A/g5z4Y+q
	wDD8D9dceawqFP2cvXK2ztSgXGabl71Rj8orS1/wV+CcJenIAsPjPQ4APUwRk7c5G8R2jmRY9rm
	thaL9YL9xk1NRRs700lLUJp/RvyrMj74ulN1k89N8bQE4P8r9y4IKebXBVPb6XuMv1CMaT1T1d2
	uI9TrXBdwNYhTUHXg2eq0Eg1xirk4dJdCtiJtk4oOiq6bKfn/cxIdvJZoGPPLcx/ao4hnK22DZU
	iYDMkhKYuS6O4hlo1v4EHcwauUykUbf0Kj3LbCDXkJ8o+9WQGcvRNlDpvN5L87JQeMP358XTRKL
	wtHIZcGQkS/+Ix1DQWNUq
X-Received: by 2002:a05:7301:6787:b0:389:b843:d67d with SMTP id 5a478bee46e88-389fc804e23mr2865546eec.4.1797143477157;
        Sat, 12 Dec 2026 22:31:17 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm25165238eec.6.2026.12.12.22.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:31:16 -0800 (PST)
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
Subject: Re: [PATCH v2 6/8] mfd: bq257xx: Add support for Southchip SC8886S
Date: Sun, 13 Dec 2026 06:31:00 +0000
Message-ID: <20261213063102.1815983-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CADOC9A9oS45dPRraMxDZWtPi=DeH70de+cMdAhCSRQ2dc+usVA@mail.gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com> <20261210150003.853955-7-jerrysteve1101@gmail.com> <20261210163450.1573095-1-weihong.guan@gmail.com> <CADOC9A9oS45dPRraMxDZWtPi=DeH70de+cMdAhCSRQ2dc+usVA@mail.gmail.com>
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

On Sunday, 13 December 2026, Jun Yan wrote:
> I'm happy to add support for sc8886. Based on the datasheet,
> this should only require adding the chip definition and
> updating the dt-bindings on top of the existing sc8886s code.

Thanks for the datasheets and for going through the differences.

That explains why charging has been fine with "ti,bq25703a" here. This
laptop doesn't use the OTG output: no regulators node,
REGULATOR_BQ257XX isn't built, and EN_OTG (0x34 bit 12) reads clear.
So the OTG register mismatch doesn't bite us today, but a proper SC8886
entry would let us drop the bq25703a compatible.

I'll test it on the laptop when you post it.

Thanks,
Weihong
