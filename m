Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268431;
	b=yC20jxfqzUHrGwreY9kU87M+I/nat6t76u7jGqsau+JfV8WhziGlwagPu4XymQLC64ER
	 OAu28M8QoIcKc9WwMxw80PByiKXYLYf2sHa/8YFaFNXByTlrb7pW6ydUJ07UwZmBBEKke
	 GeIz9yz+WifrGuxGlF6zCau2X/kY9pR823hPYN6hVAw6O7EXRoq83l2xN/HVkIHLCDXHr
	 PrkSXItKGleUnKflr62g9jRp7Kv+9ou2765o0PbB2RCS9bl021cmtYBFLXkHhfDmfWJXK
	 kWV68CfWdM93IiBCn0Lg4qiBTGooaR8eSuum9SShBpQxqApH/S+r88R634AUmsHBnuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268431;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=nupBd6jgJkLmSKubDx/+zcXK5EZaDXi0VebmE3kfNjI=;
	b=Mjh2iycbnRGoYxA03XaSK2jWPU1ZGzgGu+OmiBZzs7NMMaooPkTTdYlPZJreG802R3GE
	 pyOyo56ApQ5yKIMwpPd627UGOSkQzb0doy+CFHfHdz0XyU98zT+E5U2NkctedihtWDPBi
	 IzVSGPMJte2OKI7pPEdZ6fVw7eBdMd9itGPPHeWfE012AAjbjMuWkUsn/fcVEwyBhE0J7
	 PUq7Pz5zIJ47PkI/FhMtbP3Qzbj06BjqOG2ZgV/z9vyTYDXfvHPkh4ZQR6kqbSlHK1QUS
	 EgQxjZSYQWo46kVtKiAqC6ZzTMOJt9k4r3nnQI+kIJaaJS6tSmx2o9Jk9WfRBuZxYYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XZA0Sv3Y;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294B9606A684
	for <mfd@lists.linux.dev>; Thu,  3 Dec 2026 03:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 294B9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XZA0Sv3Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=nupBd6jgJkLmSKubDx/+zcXK5EZaDXi0VebmE3kfNjI=;
	b=XZA0Sv3Yu4r5AHte814HRmGQI/9SLaxtiK8YqAVamINWcbhmJIG76WSCri7PvP
	/KYswNHguNg2cG6ETL4rGwmjpkazkdBBapjaPyL19yjGQSn20uGPrGbgp05poBq3
	eKMdmWATudIQoirEZgYxk9v9JPPLGTx4orpfszYUJHl5g=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCHS8t_4RBrGVQDLw--.13791S2;
	Thu, 03 Dec 2026 11:26:56 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Lee Jones <lee@kernel.org>
Cc: Pengpeng Hou <hppiscas@163.com>,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aaron Kling <webgeek1234@gmail.com>
Subject: Re: [PATCH v2] mfd: max77620: publish module aliases with variant match data
Date: Thu,  3 Dec 2026 11:26:53 +0800
Message-ID: <20261203032653.54714-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179198324452.839288.10919510385745503720@kernel.org>
References: <20261014032139.10971-1-hppiscas@163.com> <179198324452.839288.10919510385745503720@kernel.org>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:_____wCHS8t_4RBrGVQDLw--.13791S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xr13CrWrKr45Zr18Cr1ftFb_yoW3WFbE93
	43tFW8t345G3W5Ga17KryFvFWxAayxGrs7Z34jkr1fKryrJ3Z3Xw4DJF1jvw1Sy3yrKFZx
	KrZIgw1Ig3y3WjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUUAucPUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gB3QGsQ4YAv4QAA3N

Hi Lee,

You're right: the array only provided addresses for enum values. It
isn't needed to describe the variants. MAX77620 is currently zero,
so treating a NULL match-data pointer as an unknown chip would also
reject MAX77620 if the IDs were cast directly. For a revision I'd
reserve zero for no match after checking users of the enum, and use
the same nonzero IDs for the OF and I2C entries.

I'd use .name and .driver_data in the I2C table and capitalize
"Publish" in the subject. On the registration point, MFD_MAX77620
is tristate, but builtin_i2c_driver() doesn't supply an unregister
exit path. Publishing an alias is about loading the driver; it
doesn't make removal safe. I wouldn't switch registration macros
as part of this change.

Thanks,
Pengpeng

