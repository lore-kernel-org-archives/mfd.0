Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890479;
	b=SX0T8qhyZHmFqgjMiDU2SwtEm7ZXQzBHgZn4VU0usNg0JGzLGaFADEpWr1XengUKuhj3
	 CaPSwc1+H4AGFjqbQQaUpHRcQD0KGLeHVqkJjpgRLgfacDXoK+oC4dWs0TRG782BASQy8
	 P6IoB4pv6drQ6jYiqBq5bXwqCEgD2S7/c9Y5E54bQ4X9fbAmHSgc5XCcq90JeGhfLo1Vd
	 AgGBTHGnuHXBPiSJHP5v5Grc64IdDjT0kSYhCJup4yNNIIoL1Xof/CoMm4IGpnKpchQ2C
	 9h3emxjUlD0J8cUYnyp2qYCyRDO4PMswcN2Al3nI7m3TkzgIxkcubKsLKaiAMv2xK+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=YpH1+jZ9PK5XAuoxJS9eZUnJMwtHI73n3nQgxtcQDY4=;
	b=cklSqnA6hICypzbGGr/ZLUBZJSol7CcUljfKcRCN2PBHze3YmBZfF/fv4xPQ2nnsfgHU
	 a62fubbCBjWQQ1L9SOVKrtbkV+FY0EH936pzMkfQiOh9tro/RoaNRhDS/f9esJ03YiZ4P
	 6BSIOkvn+JFl0UqRb2TvHWZtmZKv0fmF6B4Q8hZo1e+6wndaTDkOwIAGpOuGvzn20r61h
	 UYXl5sbEpBrwctoMRCYePjLJQrqCpkrM8unolPCWBZi1oGPQZqEDRLZIh+Sqhr39JSdlc
	 GgiWQ8z75RbOgsFHh4LA2MWi1fQW68iSh7DTLssr/NJYdaZgLlUxX05hbI0YRbp72jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=kCOeFvYO;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86507606A31D
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 08:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86507606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=kCOeFvYO
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jlQV02NyNz5B7RB;
	Thu, 10 Dec 2026 16:14:32 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796890472;
	bh=YpH1+jZ9PK5XAuoxJS9eZUnJMwtHI73n3nQgxtcQDY4=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=kCOeFvYOPlkPtUntcR826aJx1oZ5NXZNlFZZOVPAvtzmVdcVHe2YRpsbc0f/ECscJ
	 wUWReWpiw0/Ko46pT1UFGotOHKgwY0gr9HbTRg2NasgsjxRr1mxW+9En8iuWpD+frq
	 RNvPLeaMNyexPhFtnxv4g1YJJXprh0SEQ/tiknQa0E7WVQJ+hnY4i+Vam2Jhei14Rg
	 Y+hneLGfqjh/vMI0w7rO5SZ8jHdDBLmJdE43Azbly3U/mDVthilFsYjwY7OD4KMYQs
	 GS48Vx3Yu4pn1agR3I2SxtyECaUi8KWK1O+PQmMOFxOD+VUeRS5Hutr2NBGzxPpi0P
	 VNnyRNeN2Ou/A==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6BA8EVDH053414;
	Thu, 10 Dec 2026 16:14:31 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 10 Dec 2026 16:14:33 +0800 (CST)
X-Zmail-TransId: 2afa6b1a5f697c0-9d741
X-Mailer: Zmail v1.0
Message-ID: <20261210161433390yyqcCWGR2fr26WxOkwOUO@zte.com.cn>
In-Reply-To: <20261208191346.GB12361@kernel.org>
References: 20261127121734430rp7P_HaHukJyZYs7OMQjx@zte.com.cn,20261127121738923LHjBUaCxdDRPGTYPDZBDV@zte.com.cn,20261208191346.GB12361@kernel.org
Date: Thu, 10 Dec 2026 16:14:33 +0800 (CST)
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
        <ckeepax@opensource.cirrus.com>, <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2MiAyLzNdIG1mZDogYXJpem9uYTogRnJlZSBvbmx5IHJlZ2lzdGVyZWQgZGlhZ25vc3RpYyBJUlFz?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BA8EVDH053414
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 10 Dec 2026 16:14:32 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1A5F68.000/4jlQV02NyNz5B7RB

Hi Lee,

> Please separate the struct definition from the variable declaration.

> Nit: New for() loops should declare the variable inside, like:
> for (int i = 0; ...

Agreed on both; v3 will use a named struct and declare the loop variables
in the for() statements.

Thanks,
Shao
