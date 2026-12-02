Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221793;
	b=NFrXqNcGRC9s6kGxj5cHlCfACxmvHmwgk41lDzCy09EABokv48csHQtLWMmc9hR74t4q
	 o+1EGl+M9NFgW/aSEOQEBJmocIQnKY1w75N1kHzn9zXMVanV79owXZHjeeu8SMbTngfcU
	 QYg6CMsHOeJNpDpVV1FEfHUIi+YXs1dvi/EHPhlIM3OpxYkwuQhyJlejg51qiaSeIlMr/
	 PnDdbVUuMEOiOYcO0j7q9O8QCF7J/vNG9mjwwxCB1wVFK7BT4iGGweazxLJfJRIvVQHhj
	 SYVJus7tYx6X2qUyNN1maGKfZa8cA0H5gYnWxumJ2RWXOddhvwSUQwceykUUado6wGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221793;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=sNQO1+slvCFse9yzNLOtYIUweMKSecPnw0eQwWeddvo=;
	b=cj/bgcHyymUzNXgJyh7D+aqnnu/7nHEmdIUw9dDJQZhceGA3UB9XruWXvx3LgE7Ow2W5
	 rBjy3n+dUQL1ooqrZ7KQMSU2cIfM9vIuDRPwbrInl4KJSPsaqovyeTaKdDWGa12/pAsKT
	 qJ3sZmldd/P2paqJxHrlWCdLhoU42SwVvHcSzy498NS05e8y2LAo0YPfurxyPq+mWBuBK
	 +PLROKguREqLPZX0xY59amWouwrzBipwmAkzqF4AhoVe9v3zlktMSukr8lwQhr2//Dz5L
	 oc8pqPhr1cNuR50qcG1FiGibgk/+mozsZuLug+eAu0Du+cclc3hqWMVNzUi30HcvaVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OpdrsVDT;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D407606A32C
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 14:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D407606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OpdrsVDT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CBD621A18E3;
	Wed,  2 Dec 2026 14:29:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 972226075F;
	Wed,  2 Dec 2026 14:29:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8E53811EA1B6B;
	Wed, 02 Dec 2026 15:29:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796221784; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=sNQO1+slvCFse9yzNLOtYIUweMKSecPnw0eQwWeddvo=;
	b=OpdrsVDT38imABFyQ3aPpFsNhpo0C9MHuc+iduseeoSQMQ8cutjU9fUQhDSvYsewOpjFIc
	U7HSRszCzELurbpX4+0iuCjXgy1GUUnZyrrq0Cqs2JjYtuECxLBMBVbQO1GD6NZcU8vzmd
	fhEL2mIiYOeC4HCLgnBMzrPEyJu6CKU3RnIwneoSpfJnpE/yCtji9zemHx4kDIeYJcUgQa
	pMDx60k/W9IK+4cmmHbv4Bv8ymF+QQxKQ7L69g+XUYGBxmNg19H3prNQQn1ZEotxCDzoKB
	4p22m4+c475xIMfLDuJUK2AnQjaDNgzGXLrnimdbCfOmR6JFWXbL4Bret35BHw==
Message-ID: <a153e246-df84-43bf-b079-b9b28df77636@bootlin.com>
Date: Wed, 2 Dec 2026 15:29:42 +0100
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
Subject: Re: [PATCH v8 00/11] Congatec Board Controller: Add storage devices
 support
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 Markus Haberlander <markus.haberlander@rosenberger.com>
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
 <axApzd_cVguO1VWn@zenone.zhora.eu>
Content-Language: en-US
From: Thomas Richard <thomas.richard@bootlin.com>
In-Reply-To: <axApzd_cVguO1VWn@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/2/26 3:25 PM, Andi Shyti wrote:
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
>>       i2c: cgbc: Use plateform data to get bus ID and adapter name
>>       mfd: cgbc: Use PLATFORM_DEVID_AUTO for child device registration
>>       i2c: cgbc: Add support for fixed frequency buses
>>       mfd: cgbc: Add virtual I2C bus support
>>       mfd: cgbc: Add virtual storage devices on the virtual I2C bus
>>       i2c: cgbc: Register known I2C devices on the bus
> 
> How are we going to merge this series?
> 
> While we agree, can I take patch 2 and 11 through fixes? They
> look to me independent from the rest.
11 is independent. But patch 5 depends on 2.
The read_poll_timeout which is modified in patch 2 is also modified in
patch 5.

Best Regards,
Thomas
