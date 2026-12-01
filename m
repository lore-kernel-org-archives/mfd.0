Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165372;
	b=o5R8qIwpgbTL97AlGtdgg+Es4vLrD0gKDxm7SpbtGcbAKO2tl3BrZnFwTAk03jSbLgVP
	 IOOmti+d1asXQC2dmKLk2ddC4j2XyVCW7iB8pbtSv1rKVQcbD161ngV/liN6mGAI/Jy5s
	 MQOHVlFOqZSOzg88Dclg9W9NMRlxWJT3Cga0rDPGO+4CYWJJ4EsWIK3ZNbCc36f5XN0VS
	 eKfcs5resUNfTJkYlx7VgbDktJDueZKuXqwwGCS4qoNOfw5BPaiIPbWIUdXn4T7Iwaoiu
	 Zb4/EYgoTHKzKLRGytdxTyL+ywpST0iSBLRdSJAkroDtaXTVP3C3PA/Ui8QCexEKjYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165372;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Uh+7hVg0bUaZfZmKgbTIYozIuPnSRSBBYSXOOmJFQvg=;
	b=EDj9BD5cbznK0/QdbCKRKTm5andwqLSTQ7WD15KFHxSa72rcM8WAXQDtMg4dhqTVnmVZ
	 CSpvcrNRK0Yb776D4sI2d8Ba2eBHh9UFsG4l9ia7Wx49us32Ieg8zh5g7a00lEcfE1CgI
	 UdcrNbqEXtvi6N+MYCZqM1PgH6Xo78ug+hEL8UcyYENeK0c5MIhdtEH0iiVnkYOelWNap
	 J9iZvXAuMvTECumTWaeGHJGQ1LziALJOTnu16WfxZlkw48YihMgTIdXCzUlg4fcoO9Siu
	 y6UdR1Mv752mVKd4Ibvcomth0PEhWNENzG1X0pqitqiPTzQpwUN2T3NYQLWI6s92yhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BtXPYJ+u;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C607606A323
	for <mfd@lists.linux.dev>; Tue,  1 Dec 2026 22:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C607606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BtXPYJ+u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=Uh+7
	hVg0bUaZfZmKgbTIYozIuPnSRSBBYSXOOmJFQvg=; b=BtXPYJ+u1CkJMM8Mfrmr
	7Kn3fmaQR6M2OmJZWstMlx7+s8b2rotc5hds8v2vL4AMG6ND03R6KsD1fJLxUvag
	AFPToyfqs07v12XFxIvOW/hiAd232zQf9LMhznnW5md214u7fdMcbd7bwnEzsPMv
	aXsslXBzDC2znK+Q+ODlM3F2IFZGmizYvnSzirB0eTM4cisxvxSj0XEBXqxqQ9uK
	Z13YcqSjw7AEVBDeitsq8xoQMdipLxKqv9ts1BtHfubQ2Wiayo/m3pyNoxQ4ASDs
	UmnsRfI4tKSNpABIIuZH05j/wdNouWAHHRH+N9K12YAYHukvLhblRVRqPdlI2exk
	iQ==
Received: (qmail 482860 invoked from network); 1 Dec 2026 23:49:29 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 1 Dec 2026 23:49:29 +0100
X-UD-Smtp-Session: l3s3148p1@puDNVpphHrUujnuD
Date: Tue, 1 Dec 2026 23:49:29 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Peng Fan <peng.fan@linux.dev>
Cc: Andi Shyti <andi.shyti@kernel.org>, Lee Jones <lee@kernel.org>,
	Support Opensource <support.opensource@diasemi.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	linux-i2c@vger.kernel.org, mfd@lists.linux.dev,
	patches@opensource.cirrus.com, linux-kernel@vger.kernel.org,
	linux-omap@vger.kernel.org, Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH 0/2] Add subsys_i2c_driver() helpers and convert MFD I2C
 drivers
Message-ID: <aw9O-ewp8xc3IiKT@shikoro>
References: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>


> Because patch 2 depends on patch 1, I can resend the conversion after the
> helper is merged, or the MFD maintainer can take both patches through an
> immutable branch.

I'd prefer resending conversions once the helper is upstream. Do you
know other subsystems than MFD which could make use of this helper?

