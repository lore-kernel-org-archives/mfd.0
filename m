Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376996;
	b=ucLUecwCyaG+0Izywjev2UG+g4PjXsRBCBmlPKZbEAhwjAelvLqGk4AtHc7s7xlyI4TG
	 dXbPaWvGPWJuF7/69JEQRh+n5HGZGhAG2VOspLYCLoKT7OlnDyMxW42uVU7WkZzA5E6YI
	 4PUJix0dF3vwpMBYNxCZTqERwdMGG/EwlXQ8GT4EX0NlL6LN92kI6bYt5aIxn48wpKOs1
	 x7chCzYU7VtCYNnFhGC2Kog0QzE1M/izyjTkZz9wHLB6Fr5BknLr1MPqqzy7Dg7/L+MRN
	 MwvgE9+dTpOKee4T+In4lr4pvmCI8chs+Y5J2ecsNrKB55hec2fFWNBT+s0GOexH0kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376996;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=mXr55p/uAUB9E6wMzJXITg80dvTBSIxeyn+NUzMKnUQ=;
	b=mcIXR0dTf5T7vp1YS9pk1Cof2iRwQqqpc/ICkSduXw7v7Kp3wXqQi2ECJG3Y+aOMT64x
	 qXQPzdmEPL/y5UQX35wW9tk81aj4E3msNitqdUGlJPwYET6ewjJA88JcYgvnqwVdTBiUF
	 1gl6p6v0JYFREGpLvfVE1R7+SQePNIGqOe9EqJStXeb1GDkrlefUwNeVYXnIb47IzLPm6
	 qGS0quYNm3npJOb8bTLicFAHnCKhqlH37xJ4w/W+Ks+WyWeDR6u1HCdKt5V8RJFSY/kdM
	 uLJU7IeZbG/8IxXe9usQjLJ1lokmcXb3bvcTBiEUQA4FSTVUxiCKim9nBa++DQnN9qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nKrGXqfT;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0382606A32C
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 09:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0382606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nKrGXqfT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 913B3C026D1;
	Fri,  4 Dec 2026 09:36:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B5528603C4;
	Fri,  4 Dec 2026 09:36:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6D22111EA187F;
	Fri, 04 Dec 2026 10:36:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796376993; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=mXr55p/uAUB9E6wMzJXITg80dvTBSIxeyn+NUzMKnUQ=;
	b=nKrGXqfT1gMFUViNDYhkN5SwYDtV6E7GkB4sV0P2jpD/8Y4ysIwAVbdmv2xK+wLnysZPEb
	LlaCydhQQKxUZBr5Jh44KJsaqsMekjsG4QBCsPR+J/ZstmOYrRhkh0zdGfPfa3ezKaKPlE
	2t7ngJbIbK6U46aBN9zAjfnRASGoAMtSjM45ss4eEcxCNCFTwXDiuw4GPqjftRdTYODGzJ
	FzFoI8IKtkgN0cyak6F++2cND3qRVyiuBQIGmCGbz71bPINzpsuGP4cLPv3zqViVIjEWHL
	aVLUja3LvUOA7hcvDrBm/09hOGooAl7q534pMqympTzCMEbmCBP9+z5C8ClBMw==
Message-ID: <5044bc7b-5e72-4a64-8ad3-ecbb78dcb875@bootlin.com>
Date: Fri, 4 Dec 2026 10:36:30 +0100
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
Subject: Re: [PATCH v8 05/11] i2c: cgbc: Use plateform data to get bus ID and
 adapter name
To: Peter Korsgaard <peter@korsgaard.com>, Andi Shyti <andi.shyti@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
 <20261130-cgbc-i2c-storage-devices-support-v8-5-83734a668a98@bootlin.com>
 <axAkO0pVqJYOlm5x@zenone.zhora.eu> <87ld67v1mv.fsf@dell.be.48ers.dk>
Content-Language: en-US
From: Thomas Richard <thomas.richard@bootlin.com>
In-Reply-To: <87ld67v1mv.fsf@dell.be.48ers.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/2/26 10:00 PM, Peter Korsgaard wrote:
>>>>>> "Andi" == Andi Shyti <andi.shyti@kernel.org> writes:
> 
>  > Hi Thomas,
>  > On Mon, Nov 30, 2026 at 03:28:13PM +0100, Thomas Richard (congatec GmbH) wrote:
>  >> Obtain the bus ID (from the BC point of view) and adapter name from
>  >> platform data. This allows the specific definitions to be removed, leaving
>  >> only a generic adapter definition.
>  >> 
>  >> Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
> 
> NIT: s/plateform/platform/ in the title.

Oh nice catch. It was not found by 'checkpatch --codespell' nor Sashiko.
Lee, should I send a new version, or can you fix it while applying it?

Best Regards,
Thomas Richard

