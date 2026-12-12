Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079751;
	b=tv3or95tbo25Cqxm62JJ3xCGRAwca/Ku9kA26AHga3LIkRlLkN9Q51nYZ9VvSZ4kkb12
	 sgB6I0HQaNeinItb6+r2OWZruoYumTJquMYQUYjosneIFUmLu8e+Nnn8PwXCnpMmbXZXH
	 T7vlaEKFDDmBAfQZbdX7/ckYpbdYPtTOc4KgCaf2WDWSY2yj0E0r2Zx5OHU7OU6+FUEVs
	 fmNjL5PuAQL8kHF0zwmxST4e1KGVtZzsjm9ZsYD45zE6PlCdxh2qsyagRpJdeIKqov55k
	 WvTP+IaegKQKdbl56P7zXRoluqq7GnbfC2mg6jqxrfLVikS0rbWWLvqxrMLa2PpGH5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vATJd6lm5P5tlPbPDSCS93JQXiGnDX++fk7KDm7ptnA=;
	b=VcPANr42xg9t5I0TPXd0hDoUd/CbtmFni9yufv2W4ETMXi3NDw4aZeWxG4urpa7z2ULG
	 SRi/GLiXRQAsMsmJKXIphdB/hcc6Lic2vPq9cjfdQOY+MakQxDaL4bRS6U0C9EI1RYLzv
	 G82KsajWP2fPcdr+rdrrLo0XeavKkU5b68oPOFWeh3Fk+ouKhLs+5vs5T17zGGSG3VBAF
	 PkYRhuh8FJrSSFBclPTpfGFzIBp8XBY3ByNPuPchj7Y7PXNISdziOW5keVSknSMd0Z2IT
	 vORbx0GuKtFk964tKfBwVjohDRKcfIscjtxJdX+PBlQB7Tqlt9XbSJwGIDLLhVn/yug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Al+Ne8uh;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C676606A325
	for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 12:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C676606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Al+Ne8uh
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2342691a12.3
        for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 04:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079748; x=1797684548; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vATJd6lm5P5tlPbPDSCS93JQXiGnDX++fk7KDm7ptnA=;
        b=Al+Ne8uhdENB+g64p10ILymkFEN8gozn0QUrLEOaTjmkj7sPP1dvGnezAzGPc5ph/q
         jhwjW0QiMbbF2q2HMu0/RufRECIE1grk76eb8/GRsYGSiyo9LtOV6s2OBr216HMjlJYx
         lp9qmRI4HAdWWBsYCtidd1wAsKvQIk3slq7+LN8wFCy+sGLDEV33V6+NEfRXCo0whvlX
         TOXli2VGinpTI8bY1CXgPmihC0X/lOubYNVCw7PT1A2k69XjRryepG6RsSnYFhSFPO26
         Vrp+e8jqDB1B6GXRHNz5WY9t0IUqN3YaVGB2fBR8seqrXJsKlW9XSTAKjGfBtq7TMtpP
         bzWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079748; x=1797684548;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vATJd6lm5P5tlPbPDSCS93JQXiGnDX++fk7KDm7ptnA=;
        b=PRUn8qL6TRsRQL57Hv+cbdLl4PxlYjbsoCgyZizY2KPUOyEQp0Pn2R4bUCKIFJdxbS
         Z01f2oPV+39oyFaBQeIoXnmTMWUyhkgSyQKj/o8YubN5B1HnVH8vqENiR3L6+zk683XR
         yC9OljogwgwkZqkun3SkNd6arr11GT/x8vJqwysxHjgxXH2Ti5HfnquTDgUDKkEOG9YJ
         yEjCgD1ZbsjOt2BCPSYMYRH0d1b8I1Kt2K9b2rwivglE5T8KAWw+8dskjc5YkYG+ap2V
         EGH/l+HMK8VNpT6jXvAteTdmpSBir7pujinapH27RVSY7Yyy4uS+S+Qs7fShoBe0abE0
         0JwA==
X-Forwarded-Encrypted: i=1; AL+hErEfZKjbc86PNrwNCtnleC1c04hPIL4MI4AjU2Jga0DVJlAgO2n4ItlSqqQUEVE0yGzpNvA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFBnVpM7W10Hp66k1QO7eErZuI8MxXyz5XvNDGcyMPFYar9VWTy
	9ht3/PYHdEcORJaiXdEQ7s+3QVHQRVSo2rQsm5YfqLYP31TSZ1UVSVUp
X-Gm-Gg: AZFdTZeB6NIICkv2204g/jHq+urhyvef+jDzOiDedLIYDPki9JebqnRbTiVimpK+YpG
	oCDma4Fcf837TYtyM68A8w4b7/587gtRqpnpyLc/nSZR6wITiKbkrzbp9dub9HpPzWCmDOYYVJ9
	hd4lWfB/dJgUNdOhQ8eaI2uxxX49aJ4mIsLDaxDNdnxtzGMyKUa62O8B887c2qW9GOh0KYstPDw
	PaPMd9OqsWjyNZzvBWpNSoANwoDzHcIFosM7IRthVwgR58GT5KCmOW5lNT7ZAOn7FwKMRHzm+Kr
	um2o8YkT0d6zEdLv+eknI2Uf70/s231lzZ8DC5E1/mRi+VKHSelmCCB2wYb5d7t0vRwmOfXBzFH
	qaPZ8DymRFvmwvQ20iBsGJIM27ACmiqgWfx2BCuJGc/nUH56ogyL3udTgsE7yYRVYH2m6yZRgkH
	BYMh7De8a93VBsAZQ6aO2QfnCDAmqktmm1tDEe/edanaAU8lEc7G9Lg5psG6CLybRNDYNGTS4xg
	EOI1PbtmhyMfWW4I9ALkzPVXWRWWJQRTAqRN5Au8ISWjD7h17wkjZ+TYKeJ8pLxkOPv4noJ6l8m
	1ztMO5lIL8OteKeN8i/csbzMSwF38six3qfEhLDvwIt3aK+JGeLm7dGoBmSqwc8UbNw40nJmyg=
	=
X-Received: by 2002:a17:906:c14c:b0:c49:9231:5518 with SMTP id a640c23a62f3a-c55edda97e4mr102476566b.21.1797079748357;
        Sat, 12 Dec 2026 04:49:08 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950074sm189118566b.15.2026.12.12.04.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:07 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Sat, 12 Dec 2026 13:48:57 +0100
Message-ID: <20261212124900.1492494-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210-loutish-brass-spoonbill-dfa9ea@quoll>
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-2-wafgo01@gmail.com> <20261210-loutish-brass-spoonbill-dfa9ea@quoll>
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

Hi Krzysztof,

On Thu, Dec 10, 2026 at 09:16:52AM +0100, Krzysztof Kozlowski wrote:
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Thanks! But I will drop this patch in v4: Linus and William said the
watchdog is a separate block at 0x480, so there is no TWD node for
BCM47622 anymore.

Wadim
