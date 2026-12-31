Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723960;
	b=YiUKhKpxzqpxE0T6VkkLieJ22GRutrwAuC7m9DwXl4kkzac33ZAEbd9CrqwgIYeJYoGX
	 u34V7Id5BuQCC4hFUs2Vn7jFsvJNQg7iVdEpEt2j7Ynh9iLCr4VEx3aQZyjkiNVQpiD+i
	 o/eXwqQM0J6sNsBM2FGEJO26FmAhVlIFBG0P08LHOcKl/8Yp282SmV22zWfpMSb0f5G2G
	 1lsXbOw3UJ3yxs/aGU2Rjhh+IfhbYQ77WTY/Qu2Q5F1b6NwmB1lbjIATfW5avbswzzS3x
	 IyR5T9uiitfgjk8T9+nnSUwAI74eKubKHr+y+jxQFhdpMe9zK+sqod9DrP7y+EbhAyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=fo+atS3wOVuwfTay9t1YdmZc/ifMXIDi8eXE/SszHL4=;
	b=MNU50U9RI0uDFf9LIVdFTPjEWxDdt8Nq0PBb868AmzGT99EPeBQEFT1HBu9iEBApETuL
	 zEhZMyfUXrJPSuxyhikPXIyxvzVhaPxOhs61jcSeLT4OYTW1gTIdsnG2C+JcFp/aImbGz
	 vaFkhbSqN8cSvf/PmyZ217/o8IGbilfHxVTOU3Jt0+IkY0aFawEOqw7gzqaChP3UnEaN2
	 LyCrnrpwjocUM8cu/ilp5BcMRNRhslosXmlgFmKznYntLfH65n1BuNGur2cbg1Md3SoXd
	 H7ILSFnabt9YiUqh2b1lbzJFlHd+vHQKVGTD2oUVeuRgadNpxyT1TZHM+a3kg2m/95A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=PSXLujDW;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282E3606A687
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 13:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 282E3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=PSXLujDW
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 3985CE8351A;
	Thu, 31 Dec 2026 14:32:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798723953;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fo+atS3wOVuwfTay9t1YdmZc/ifMXIDi8eXE/SszHL4=;
	b=PSXLujDWwjuWk5Vd149OlgKGmmibt+KUNvA3oHDx+lSxRhWJz3b8RyaIJAycNwExXxyFhq
	mba0Rj3fEteyIzmuI7zo6bNjKW7EakE3NzrszHj+fmaQn0M4Bj5FHmjhcAZdzISJqyjDpu
	o72yLj7j7ogUTt++GzTRp2P1eRdIc3FEE/qlxzNDosRlgVXJPqM6edujWPHR4K1uGcK0HV
	0ZNUyAeeiDdHv5ZFTzOwnQsiMbzs1S4V4rR/+8Bjas2uNtY4eRDKGILJ3Fc6e/0l+ngWk0
	jJBQ1At5PkftZfUhty2UUgXqRWntEteJ25rEjFhJIQBm8W5fOO6XqlFVhneaKA==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id 2gdJ7-19iegJ; Thu, 31 Dec 2026 14:32:33 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Thu, 31 Dec 2026 14:32:32 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Manuel Stocker <mensi@mensi.ch>,
	Bevan Weiss <bevan.weiss@gmail.com>,
	Markus Stockhausen <markus.stockhausen@gmx.de>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	mfd@lists.linux.dev,
	linux-watchdog@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/5] dt-bindings: mfd: Add Hasivo switch management MCU
Date: Thu, 31 Dec 2026 14:32:29 +0100
Message-ID: <20261231133229.2074049-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231-scallop-of-splendid-glamour-8c75bd@quoll>
References: <20261231-scallop-of-splendid-glamour-8c75bd@quoll>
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

On Thu, Dec 31, 2026 at 11:42:09AM +0100, Krzysztof Kozlowski wrote:
> > The functions have no resources of their own, so they get no child
>
> Which functions?

The watchdog, the temperature sensors and the fan control. I will name
them in v2.

> > nodes. The MFD driver creates them.
>
> Drop, not relevant here.

OK, I will drop it.

> git grep F1100WP-4SX-4XGT gave me zero for F1100WP-4SX-4XGT, so are you
> sure we have such board DTS? What is your LLM describing here exactly?

Thanks for the hint, my mistake. What I wanted to say: some Hasivo
boards, like the F1100WP-4SX-4XGT, have only one MCU that is the
watchdog and also drives the PoE LEDs, and this binding does not cover
them. But that board is only supported in OpenWrt and does not use this
binding, so the paragraph does not belong here. I will drop it in v2.

And yes, I used an LLM to help write the commit messages. It speeds
things up a lot, but it can also make you sloppy ;) Time to read more
carefully...

> Looks not relevant to this binding.

Agreed, it goes away with the paragraph.

Carlo
