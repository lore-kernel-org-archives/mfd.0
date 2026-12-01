Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165430;
	b=Yu6QhUmVDUZmddLhS+16UhL9tTViutQuXSaQmp79Uw3lgQEZLCazQRjmkZ1YAB1oHJdZ
	 /mSOXdhjd4RijIbHME3W+uhNVve0fD6Zb7ym6aAYnqIsdbuZNEmOsXluhJM9uw3F7Rsrc
	 5bI8gg/rqTZdLkCVEKaxS/g/TSu1C2km3O5M7ft9OhFT7naEnA/+hdlnrgyVtpjMoJefu
	 5nOOZHmtjn9ggnnJtKdPE5QzqdNgf1uYnxWUgJ1y/jq9HaucgWY/luX9+V2KIrgoXhrQZ
	 ls8d+vrrqFtZeS0nMAMBkfSqHGkvrcVu5v4+HowTI0MgdiaBQwIggH32tc6PHJN/qYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165430;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lqsn1P5VX1T3D6QReTAZ6mKA9UpiWZXg3rhT1gVWkg8=;
	b=J5qB4mdViewmTWyr/cCicIKio3kT5hYc2bxf+wiDg+Oj4hH9UR7+6Fdif5+gzsX9YWhe
	 e2XNyr002WeQE56FCXK5NDflkejhJJcfG3s0coS93dGUu8yLoeWgqRZm/dGR9oiJdwz+i
	 XfafNnt+6ZqiWZ2tSxVgFBJUxYuWvIkr+QMQa9XarIeV1b4ZUMpntnNaoEn0BArFijf/j
	 FCtp1kaNqkvgXFw6TSxxxlaKk/rG7h8mTNZdxNkgZpWkS7jfdp1s7S4M/z979ginSjFs1
	 6VShck/GldAox0TLO+xNQZzZS1WYNpFgBpjWtFoM3jHBALUDVau50OZnu7ghX/E/sTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LyZl+XMc;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D56606A320
	for <mfd@lists.linux.dev>; Tue,  1 Dec 2026 22:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5D56606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LyZl+XMc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=lqsn
	1P5VX1T3D6QReTAZ6mKA9UpiWZXg3rhT1gVWkg8=; b=LyZl+XMcCEIGka9e5EOB
	FhC3J+/t1seEekvlKCYk4sxaT9TuP7qN+wNjCLaT+udL5IlBfoYhBEiu0pDw/sau
	OUUmd8lAM/b9v80xWbTkMzlAGO6kU8qLptTykEssLPkdqvLbFIdDzT9g0a0e9k8e
	ySMjX72yDP/wDLwHxdxPgw0IQdztidssrhnsJSvhTuMldyjnrUEnMdF57GxYbNJZ
	4DL4RQIiEIAj3A7hZ8uwv/cXmlUQG+p3RFFWMMRx62PQEdGZm/6Mb62hJoUq6Ylf
	/DJaFGv+ClKJqsV2oAaFG+DwatYZZ0UaV2tHlDyJkbvvEH7hUCkDp7/xFn+/BcAn
	vg==
Received: (qmail 483222 invoked from network); 1 Dec 2026 23:50:27 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 1 Dec 2026 23:50:27 +0100
X-UD-Smtp-Session: l3s3148p1@T4I+WpphQoYujnuD
Date: Tue, 1 Dec 2026 23:50:27 +0100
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
Subject: Re: [PATCH 1/2] i2c: add subsys_i2c_driver() macro
Message-ID: <aw9PM_y9LYe8hcEI@shikoro>
References: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>
 <20261201-add-i2c-subsys-mfd-v1-1-e7b1db408abf@nxp.com>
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
In-Reply-To: <20261201-add-i2c-subsys-mfd-v1-1-e7b1db408abf@nxp.com>

On Tue, Dec 01, 2026 at 05:45:51PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
> 
> Add subsys_i2c_driver() and subsys_i2c_driver_probe() macros so that
> I2C drivers registered at the subsys_initcall() level can avoid the
> open-coded init/exit boilerplate.
> 
> subsys_i2c_driver() replaces subsys_initcall() plus module_exit() for
> drivers that need an unregister path. subsys_i2c_driver_probe() replaces
> subsys_initcall() for drivers without an exit callback.
> 
> Signed-off-by: Peng Fan <peng.fan@nxp.com>

Acked-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Applied to my for-andi branch, thanks!

