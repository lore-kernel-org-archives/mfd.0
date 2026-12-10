Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890230;
	b=5rWeHcfqX+CKjC66+/k3plU6D4rnhLXTNrS432b41G0ScJ1KSA27eE96CoLWhFI/h/TH
	 drymFydUDQHDYE1HZVgjSAS8Ro2qPdOsF7okA15prSWo50ptpkr6QLnbxwuI/Jehu4tji
	 LZV58yOq4xR2zSr7d9+/zhN5fCnfoxSwi39gebFKva6GgdifyHMNSe6xJBePZFYM6vfCW
	 9e35tSqiw5J4Kbx1mKgANrWMUKhMCF+Cb22buubBhUa6jTlVNORRj/hmEZIyeabGXouk/
	 pPLL/XNI0yx/xKUSV9WMsaOR62cAaFP6wERVUCeKleorqmj/urCz/rQBIFvrXTnMNvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=Vdr3wikPxd15BsVEGrHkQXAE9EleRWZxS1EHF+7uCsg=;
	b=WkWE7tYPCNQVBg0iIjMoWgs/W7W5CS4lRCDFMA/xBOGGLzMrxyX28zLIHuwrQtDn0CA0
	 TYnkix6NubLuY57a0GrwhPNDqvB1hUZOMpsW0Dt1rQMxwYJAsImUN2UopmWZAZCulbpiV
	 ZEzKFVVEY0+qAQT+ftJVX67Hy0YxMpFRsBqodYeMS2ZHfsXHANTFRT0DutNXMXIYj/PtW
	 992HbLnESqh61faMD/5+gE52Yi5Qt3nVIco/tGoqHzwIjBIJ+vt/j0YPoPw+wdK297fpK
	 mgk2eBtNRxEm1qf1laFedMiAcN3Xm9YRbkZL2ZIht0ZTjWFofbEh013+0Ncg7mIc3Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=Ir93o6eL;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9D3606A31A
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 08:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=Ir93o6eL
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jlQP80D8cz5B7RX;
	Thu, 10 Dec 2026 16:10:20 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796890220;
	bh=Vdr3wikPxd15BsVEGrHkQXAE9EleRWZxS1EHF+7uCsg=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=Ir93o6eLSo1/F/Tgq9F+jL5hguOsCE0SbUHnz0lCxHx/dtKCKJswvCygTNw1ALH2T
	 c8FeBMpKARYGBc43WHYfgQHuY7p+plfFbzkoYrTZNb8SnkPGRp7RXVQLAkm5Vkl+NU
	 OhJS9YfWfAaDAgJ6VTjOFpY7TODH+FFptQr14rg4ELRNxzN1/l5tg1g3gmBIlyZsjd
	 WOzpwjBrsT3s73vo2wHIyxXdEo3KXWidynECl5vE+w55jjM5t9qbi/HAkPBByjhHxq
	 A6Z8aGGadZRO7X3n7aWJcMoTDZvOk4mSHyNKZ8X0W7yuybzWntUDDC00Xj7JrjtyBc
	 dfNafSzs1IoHQ==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6BA8ADt1004714;
	Thu, 10 Dec 2026 16:10:13 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 10 Dec 2026 16:10:15 +0800 (CST)
X-Zmail-TransId: 2afb6b1a5e67836-927c2
X-Mailer: Zmail v1.0
Message-ID: <20261210161015596XxhWJWL5JsBXSyDpZuDKX@zte.com.cn>
In-Reply-To: <20261208190930.GA12361@kernel.org>
References: 20261127121734430rp7P_HaHukJyZYs7OMQjx@zte.com.cn,202611271217367487h3LD_GuX64e0UExSRdAR@zte.com.cn,20261208190930.GA12361@kernel.org
Date: Thu, 10 Dec 2026 16:10:15 +0800 (CST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <lee@kernel.org>
Cc: <mfd@lists.linux.dev>, <tony@atomide.com>, <linux-omap@vger.kernel.org>,
        <support.opensource@diasemi.com>, <patches@opensource.cirrus.com>,
        <ckeepax@opensource.cirrus.com>, <alexander.sverdlin@siemens.com>,
        <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2MiAxLzNdIG1mZDogdHBzNjUyMTk6IEZpeCB0aGUgVFBTNjUyMTQgbWFpbiBJUlEgYml0IG1hcHBpbmc=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BA8ADt1004714
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 10 Dec 2026 16:10:20 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1A5E6C.000/4jlQP80D8cz5B7RX

Hi Lee,

> Maybe a comment here.

Agreed; v3 will add a comment for the reserved bit 6 entry.

Thanks,
Shao
