Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224156;
	b=pKmaxnKSDpnvLKh4VMPDGFWFtsC26Hbj2qMrGNIdJfCpbxvwcyLnKGwLWLNaYacHYIwj
	 1M14bQ2xUf313HkKE9QJMa/NPJ0Zk+QU0glmTAcXkFmNEDlkcDMX1kiRSvC5wLaJOrgIV
	 AMfm3mvpBd2HAf37fZ8E2YjLjiuWyIVndokhDODmSoir9fRxXFyCkRVOqaUIMal+Wo0Bq
	 N+6Sv/UYXjndUm2BhPRbIazrjFQ+ptV3YbjUQ9vA5B2A6fbhvT8OfLt+5Yz1ZqXKXo65d
	 H7DWso1Pa/ElbTvOtDUvg0veuY9vza1aEFyG40mUXz9Wkq/M4vBfzYcXPABsBm0Il3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224156;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=6W+VAn3YFo6+vrYi6tX8XRuZVsW0zVJqhMDhZpqxmbU=;
	b=0dC5zjrky+QZx0sqRnCiZeoCkn5I3Ap+cMpIk3lySpG+3VcjHTC4TdkjAmyZ8ry/oxSY
	 Wa9ScTTNvxrCv9jjvkVyV9PfZ81kOFAaXR6D/h1PG+Pmf/caIRCNX2V9R4YFcsXKQ+wgI
	 KlELJtyMOWVuXlXxhbgk/EgI/QHTKKN3xB83eac1zLhEVnzaVtwPi10bTs4+S+gZlJKGx
	 QnYGw0pNDIo2dRwQIb04mrxnJGM7+AxmoMkSV0mRpB7NPHIp4nB6n0Izxyzky+9y5MzHQ
	 BuCvbFy/bVekYqNLJADTQk5S/XzyCvM4Gp5ZsxtVUlRj0s8/2x87i6xpUN23iAiRgog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=efXujlZr;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71066606A322
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 15:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71066606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=efXujlZr
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C7B11C01336;
	Wed,  2 Dec 2026 15:09:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BF2CD6075F;
	Wed,  2 Dec 2026 15:09:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AA76F11EA1905;
	Wed, 02 Dec 2026 16:09:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796224144; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=6W+VAn3YFo6+vrYi6tX8XRuZVsW0zVJqhMDhZpqxmbU=;
	b=efXujlZrz1N+y9+76G/GBPYw84d09X2jZ8p61DMJxbaxLOkPirLYqZUUiPl6gIFuw+GskP
	T/YCxd/YIBTs8uNoUmbM8LxaG4C15+rY6tlbV738Ur4bwXOScdNllMw/GZVYPkG75xLqnk
	w6sBBS4JLWy8qbdmgO/9hcYJWQcDocfGcuOe/42iw9At/FHlJKpGumiB0KFsaXE4JWGTQY
	K5RiUeCktrO/4DdEwNiqIsXAPZMzi38EKcveWn7wzRtGkUI6DmJ2aXRqqA33dgevKb58/0
	fROJkwgn2qMNV2LheitzQ15mp7Pbsv2Ybbb7weUe+GggOApBwYme6BvPdnZElQ==
Message-ID: <d3483ea4-8046-4ae5-abaa-e30494d823de@bootlin.com>
Date: Wed, 2 Dec 2026 16:09:01 +0100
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
Subject: Re: [PATCH v2] mfd: cgbc-core: Add support for conga-PA7
To: Lee Jones <lee@kernel.org>, markus.haberlander@rosenberger.com
Cc: mfd@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261124-cgbc-conga-pa7-v2-1-18a114b1801c@rosenberger.com>
 <20261202145846.GD43081@kernel.org>
Content-Language: en-US
From: Thomas Richard <thomas.richard@bootlin.com>
In-Reply-To: <20261202145846.GD43081@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/2/26 3:58 PM, Lee Jones wrote:
> On Tue, 24 Nov 2026, Markus Haberlander via B4 Relay wrote:
> 
>> From: Markus Haberlander <markus.haberlander@rosenberger.com>
>>
>> The conga-PA7 is a Pico-ITX board with an Intel Elkhart Lake SoC, like
>> the conga-SA7 SMARC module. Its board controller is of the same
>> generation and is accessed through the same I/O ports, so the existing
>> driver works with it once the board is matched.
>>
>> Match the board vendor and name.
>>
>> Tested on a conga-PA7 (board revision A.2, BIOS PA70R026): the core
>> driver loads through its DMI alias and adds its GPIO, I2C and hwmon
>> cells.
>>
>> The patch and this changelog were drafted with the help of Claude
>> Opus 5.5 and reviewed and tested by me.
> 
> This does not belong in the commit message.
> 
>> Cc: stable@vger.kernel.org # 6.13.x
> 
> What?  Why are we specifying the version?
> 
> Also, this looks like enablement, rather than a fix?
> 
> /me is confused!
If I'm not mistaken it is allowed to backport patches which enable
hardware support without code modification. It's like adding new USB
device ID in a driver.

Best Regards,
Thomas
