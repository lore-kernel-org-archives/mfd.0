Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205436;
	b=4R2F9abwnqdEVPeIh3S/dLv6N6EaZg0guW7WXEhexl0/7o9h5M9dARE+OguHpDF7fqPQ
	 vDO854UYYcbc8b1uccW0yeIpXmDSV1LoYeT5xZyfvViUYm4tdlFLZxbvTThzKkFAEqJ54
	 O/osKY3QkXwgZDAmxR/JqZl8WS3zNQ689tbstZ27+wh9JopiSdE/TnbQnBDFdiR1LAv8I
	 6aRKEFiB6Dam5tkyP0pqVb4Km/EzpcTkN78EzhYXTtxg+5WU80UmHFn7lcF3K+lf4KakJ
	 1RlRjL77gllv0+fkq5ydysvJI4pJsoaRRQ4dOwlN9sJoTx53tkSjdqWKYEzc00Itp8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205436;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=u1ubLUQzDAmrCO6L/u7iQ0m0r9DflhNvMdpRSnCd3T0=;
	b=EC8S5BvdwpM0ga2WP+dzXIhcqbRHSQ6M+I/FgJCiRrIffVsM1wvwl4a4XpOrpeRVH3Wb
	 Kkwv16mEnwy7LdQUH+EsolBGCdXjd3nNLwWL2au4tdhBkjDBceVUX7RqzdNmzBzj2Dtin
	 HnRqUzGAfn5FV/wCFOsRkOIsn+GeT8oyZDvYmxfkwNQXdeVAClxXh1/KZ1sj8v9EFBO4D
	 HMz2BswlJiTE0jqQDXobgHX3/jCIzf79FZQb7OCUoYyQwX3UNjc8NiSI4ZtDfBZHrLvvE
	 VAzViyLgIBXk2eySJ9Rhnemvx7NAxSbfFcFtuQQJMIabiVyziB0AZG292quVeF2DafA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="lvY/dyco";
	arc=none smtp.remote-ip=95.215.58.214
Received: from mta1.migadu.com (out-214.mta1.migadu.com [95.215.58.214])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CD5606A32D
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 09:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85CD5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lvY/dyco
X-Envelope-To: mfd@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=u1ubLUQzDAmrCO6L/u7iQ0m0r9DflhNvMdpRSnCd3T0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796205432; v=1; x=1796810232;
 b=lvY/dyco/+Vvic8ZGwrZ2pJEZ2lB/nhJjhQat4HbBSAbZeYxMjjKCa6bJ0y0m06nHfMQxQRe
 tjmbbkxepbytke9sGKODVFUm0XKXU30HkwKH2uQIx2ltHIXi78yACCNI6i7Z0bKAjEtrlDyxccc
 fZBuVzRo95VkB54k5hJA4Pfw=
X-Envelope-To: mfd@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b25cbf3d621ac4b9;
	Wed, 02 Dec 2026 09:57:12 +0000
X-Mizu-Trace-ID: b25cbf3d621ac4b9
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 17:56:59 +0800
From: Peng Fan <peng.fan@linux.dev>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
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
Message-ID: <aw_raw2Ov4wYsp_y@fedora>
References: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>
 <aw9O-ewp8xc3IiKT@shikoro>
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
In-Reply-To: <aw9O-ewp8xc3IiKT@shikoro>

On Tue, Dec 01, 2026 at 11:49:29PM +0100, Wolfram Sang wrote:
>
>> Because patch 2 depends on patch 1, I can resend the conversion after the
>> helper is merged, or the MFD maintainer can take both patches through an
>> immutable branch.
>
>I'd prefer resending conversions once the helper is upstream. Do you

I just dropped the mfd patch in V2. Will repost mfd and other subsystems
to use this helper after this patch land in upstream.

>know other subsystems than MFD which could make use of this helper?

Yes. At least some gpio and regulator drivers could also use this helper.

Thanks
Peng

>
