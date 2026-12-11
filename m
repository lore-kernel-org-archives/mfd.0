Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016681;
	b=TxoSdB8VfHZI349F1NU7KVGMpFvbIyaA3FUN4SXoS+ReK2W8sDT7q2Z85j2IwzAf1W3h
	 kh5bDbu2bjb68qaAZsTDDjgTgp+7JqgIJtOpFUswyIRTLLYH+Q3R3COuCvKxpwYm+94/L
	 2nKuuGtfINuLlyqpmhvKNURcrlRWwdywWJ2dV9ZVsIc1QchRWCfXKQfAgn0YWR+62ieDC
	 2emPaeUar5LktqEtrJa4yr9PyvNRL/9DUcctCo3BT1Ux9HehEkQTnhSwV2frvk08cGDOe
	 /oaZ9UBi3BQkzhXQf5rv+Pz/lkecCiHAkVLDWoMx+A5MXSQsYIiF1OZYa/JQuZXTOIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016681;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Q5KGjzu2wJruwKgeubX4XGpLgH4Yqx7vKNx6Jq2HBjk=;
	b=kR79J6Wz+y5N43yc+T+BnrFkU13ZVb2/P6NV70beMWFXhDFQNB5a2cOj/TWQStDWiUTx
	 TpEWDczzXcZr5jRlZSpYbgVTVqrfECjdjX+xkFL4bitEtZbdwv9BqH/CnebOlRAe8Gchf
	 QW6ALFFEednaIXeU9JEO5XC9FLaRM8WTMmc/ElGs7VRxSopi1MUothDDpRz+Is/YIjpMP
	 cVxnOjZxytk7q5x3t7YvpuMvGhPEV5yzl8cZnXuYM0iUL9277/ZJ+R1eHpFWcfTijMyS+
	 JPByy8xcsazqeDg6asINdbOcwQKOfOYIhBeFGxbzPw7oGYkJEgF07i2yyaZ/kavX1Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lgw78Tov;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0A3606A325
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 19:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA0A3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lgw78Tov
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 407914E41972;
	Fri, 11 Dec 2026 19:17:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E7B8460223;
	Fri, 11 Dec 2026 19:17:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1DF6A11ED0DEE;
	Fri, 11 Dec 2026 20:17:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797016673; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Q5KGjzu2wJruwKgeubX4XGpLgH4Yqx7vKNx6Jq2HBjk=;
	b=lgw78TovCiwu7s+E4r2QT7rQGvmJyO6WxcZkb2TfpgeeT+wW0pj8VdlF2CYbKvZnZKWo1m
	21n30KHTK02tC2/yC6OSahd2tUgB4t7b3eO26UOuZ9NtueAjgw7W1RZamkI0lQLOHUpjtM
	caeCF1lnYjKopukwxnT0DUiHpwzXdjn26JvahPmwOACWe7Dg7XrUDsBHpdDsn6AWi/K9m0
	e0j/1toZfDMaxDSBWiRNYj3TqfdVQ6q2dDCeALlx4rL8NrsCAOFsR2tU4EAOTosBRT/WOh
	wOOA9xkGmGuYp8JNfkXj7qmcO1tsFVHBCUoT/w3ZoWdFDyRW6Yhmd+iaZ1YY5g==
Message-ID: <f0be6c87-4afc-4fe6-9fa0-a9264a9fed94@bootlin.com>
Date: Fri, 11 Dec 2026 20:17:50 +0100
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
Subject: Re: [PATCH v9 00/11] Congatec Board Controller: Add storage devices
 support
To: Andi Shyti <andi.shyti@kernel.org>, Lee Jones <lee@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 Markus Haberlander <markus.haberlander@rosenberger.com>
References: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
 <axnkqKsmb_ktFwGj@zenone.zhora.eu>
Content-Language: en-US
From: Thomas Richard <thomas.richard@bootlin.com>
In-Reply-To: <axnkqKsmb_ktFwGj@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Andi,

On 12/10/26 12:32 AM, Andi Shyti wrote:
> Hi Thomas,
> 
>> Lee Jones (1):
>>       i2c: cgbc: Propagate hardware errors when polling read status
>>
>> Markus Haberlander (1):
>>       i2c: cgbc: Fetch the status of a write transfer
>>
>> Thomas Richard (congatec GmbH) (9):
>>       mfd: cgbc: Fix use of negative error code as valid session handle
>>       i2c: cgbc: Use real I2C bus names
>>       mfd: cgbc: Add I2C platform data
>>       i2c: cgbc: Use platform data to get bus ID and adapter name
>>       mfd: cgbc: Use PLATFORM_DEVID_AUTO for child device registration
>>       i2c: cgbc: Add support for fixed frequency buses
>>       mfd: cgbc: Add virtual I2C bus support
>>       mfd: cgbc: Add virtual storage devices on the virtual I2C bus
>>       i2c: cgbc: Register known I2C devices on the bus
> 
> as I didn't receive any decision, I took patch 2 and 11 in
> i2c-fixes. They will be sent for rc7.
Thanks for taking these patches.

@Lee, do you plan to take the remaining patches in your 7.5 PR? If yes
you'll need to merge rc7 in your tree to avoid conflicts as Andi picked
PATCH 2 and 11.

About new Sashiko's complains, they are legit but can be fixed after
next rc1.

Best Regards,
Thomas

