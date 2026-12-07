Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663111;
	b=plTaIeLHcndKsh3w1woJ5o0bmPqdnTJnFUFDtz2QlyZN9Q5W5RLkCB8BAYahDXqwTCOR
	 Rl8i9c/++O22flbEOAaY+Bsd8CSoiPodu/ImXWMUFxGOjIezIL/ZrJ1uBftVA+//DYR8Z
	 N+KcNukJpYmvxf7tpTiZO50eh4KDNgtWdYD7W2GAG1QrIQyS8s5svA7yZ6bMgRboH7Iq6
	 HMKe8T+8gexLvKLtZxbEPUqcCvZczaqN9s2aBm/uJFlrhPWAMd/LLkAhhrE+iSLpp4cQ8
	 pcSmfD/SURXY37DjWVuAPVJNwCI0WVyynFO9IlVzyavdhD0KSvaPNy7koYVaFjv9JTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663111;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=DlXSQG9ch7WN9eDbHFtKdNwOiQkgBeGJ5dHB8eduTfk=;
	b=FbTPCGpPON5tQOBn2vAWm+OHrL/Uak7pTLa3uLU/MFRBSzqKKpgtHSykLC8MHi8LdvnG
	 qg6qLudarqhuv8tBmcKf5oEvLtt/f4WMVPFT6wWSjmskGwvzBhckuUr8h8yEiOxqMAfb6
	 ePVCrN9z6p+j5XIglwEer30344+ifWwFiWH5AYp0dXGn9MkD2bivIv+F93fzykV/QlflH
	 JlYcKQe3NR/ydqVDOMARQnOHPXDUZHviKdL2Mn6S3GCI3gjcdtBtJgqdnbT9y6/31/3a4
	 XCo/75/UwNDYr4TG7BmfezAd6gT/uWnCHlCZBhthda9ON39dxr1AwA4txPRnyyxJnXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1GWbrdqK;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAACE606A31D
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 17:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAACE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1GWbrdqK
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 3D90D1A19BC
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 17:05:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1277960435;
	Mon,  7 Dec 2026 17:05:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id ABC5811EA15EB;
	Mon, 07 Dec 2026 18:05:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796663108; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=DlXSQG9ch7WN9eDbHFtKdNwOiQkgBeGJ5dHB8eduTfk=;
	b=1GWbrdqKpqkZHLdkKy1XTPzRvER4BfcmsHdKtppuYK9zpUl9kaiCPs+3x2Lf0sBgFvqyh2
	0YnfXTfrbLJZNFX/V/T3AH69zvcqW7dFzXRK/CQ07LcobBf+3VJedgw2h35mov54nVjbKs
	h2W3/lTxVtnjqx+N97Zn72U1NyGkpHqRFloItpOGpVbZjNYjxqvoz47eAt1XORr5Rj8/Nr
	Em2hGZ1yy1fTqNO6puRxlR7gpnL+glfXLonzCfFT7oI+EA2PepkxRviaYxnt3YfZBZp22n
	cFiKLC1pfkgg79u0zNRB+FikPVV6qke+s3/Gyo4oN0xzcCKrc75sbk3PSc9Ptg==
Message-ID: <d7233cae-fa5d-4464-8d71-01e5cb45c478@bootlin.com>
Date: Mon, 7 Dec 2026 18:05:07 +0100
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mfd: cgbc-core: Add support for conga-PA7
To: markus.haberlander@rosenberger.com, Lee Jones <lee@kernel.org>
Cc: mfd@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261202-cgbc-conga-pa7-v3-1-5964985b95c3@rosenberger.com>
Content-Language: en-US
From: Thomas Richard <thomas.richard@bootlin.com>
In-Reply-To: <20261202-cgbc-conga-pa7-v3-1-5964985b95c3@rosenberger.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/2/26 5:06 PM, Markus Haberlander via B4 Relay wrote:
> From: Markus Haberlander <markus.haberlander@rosenberger.com>
> 
> The conga-PA7 is a Pico-ITX board with an Intel Elkhart Lake SoC, like
> the conga-SA7 SMARC module. Its board controller is of the same
> generation and is accessed through the same I/O ports, so the existing
> driver works with it once the board is matched.
> 
> Match the board vendor and name.
> 
> Tested on a conga-PA7 (board revision A.2, BIOS PA70R026): the core
> driver loads through its DMI alias and adds its GPIO, I2C and hwmon
> cells.
> 
> Cc: stable@vger.kernel.org # 6.13.x
> Signed-off-by: Markus Haberlander <markus.haberlander@rosenberger.com>
Reviewed-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>

-- 
Best Regards,
Thomas Richard
