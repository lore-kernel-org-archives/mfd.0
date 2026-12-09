Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853910;
	b=ScLq+bImpgKXQN2f4/eLqRfCvM5GxUh2RS3/qVJ2zy7Yk0AfFPzAlZ3sMfizvr59z1Gq
	 z7HJ/mzI2cvCUj1kci2ZcX8146aijeqcI1a7x4+v0PQDGMn2qmPJh9JhvTj+WvOBE+5ab
	 r04MvT+3JS7PwF96ijmX+chZr+P4Ji+fcu4ZaDAib5SYmkQm/0kQi29C8VDfqxWx0+4F8
	 RmG0p8rHTV22yrgbdOXSmGMAq1mekcRRtuY6wjr1Sg25faMRcAggzp8vPKdTYGUfADR97
	 ooSEjM7FmQdCMG1dhMK89/rXIzh9HRTtSutBqblSLc2qKbYI0b7Ijv7fWreLUL8Z2Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dM2l2shTlI0blbJFUJAmcOE9IQ+RJOEBYHAtUNZVkls=;
	b=ucJdbB5UoNmH6V2AIDiDIhmawtooroUTQuaowCmJl5mRX8BhBjRFpER1Ip1ieNViqbRa
	 tq4wLRiWORpvaVOm8mPSiFisa2eNn3fKOwc5rPJmWP98/EHtkmxDOrOsoKi0U2dqpMBxq
	 r3/48EH/YyVZJkdX3lKtAa2Vs7L24x/tltRi5Oh0S1249lvvM6BOA/wYh2Ta8ar6Y8C+D
	 4t7HRVd3cQt9dj4FmvnX+vmv9YFrjJJLZisEq9BxnlNjSK4oFn538UfCobPxCMLi8VCLJ
	 1mtLzBO1K9XDqSybq/8b/MvO1p7gCfjB+lQ0w8L1seK5RRJrWKJ/XnUyiOCnbQ1gqyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFW0V5lq;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DEE606A31A
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 22:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16DEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFW0V5lq
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so2052532a12.3
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 14:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796853908; x=1797458708; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dM2l2shTlI0blbJFUJAmcOE9IQ+RJOEBYHAtUNZVkls=;
        b=QFW0V5lqmoOqOXsbl+U+QuNpkcBUV5Eh0LC+XH8gtjRDJSQckfOvBXz7NQXmbuzj3y
         /SSxdeFMdRTNgnWSNdg40m2/nI0kMu3n1yvmLhng5BsSMTAYPnnaRv6UZlyD7hHMs1MH
         DOCN6oCGoqee8qOdoCmdRZkUXr1gfwvaKpvEcyu+TLCwOBzna9MfNGO+HojWoEvJaRFJ
         UqEhZstNhRhHi839mKRDgGSuer82FMGv8L7hTf0jmx2dkWQhNdP9cbNqxpYqyJyrHDIV
         ktIkuahSBdLQccCjHc2Q9borjBAt/nvc5GfRIU/mx3jJ8p0msGcj5Caxveg/8irorK/s
         sI6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796853908; x=1797458708;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dM2l2shTlI0blbJFUJAmcOE9IQ+RJOEBYHAtUNZVkls=;
        b=avACmP3K6xpe4i+zRG4w9Q7vStotGdcaDXObUvS/ztlsHmgb5Asj3hjcLTDquvhN+n
         Mw3yR5EogQQpV0mFxo1VZs7FR0SNdNZ9HUGPDEjoRxXUAy2DTMraXX8tjPeK9hGsMUgm
         t5tbGsWHafP6kS260LED3VAZGaug/EDR56EvNEXlmRlSS3HIK9EJGDf7IWVfswNJckP0
         AKqzrRtzSX2nSyDJDk/F8N36DfO1nMl5N5aSY+sZlCDs/+oZOx4F+1M7K5hOn6kbAp+E
         4PfjFM5XdxCEnAbDUu6nU0PFct4V/0i6oqpjj7dgs1+ltaQJ3sloGAnpoKgVpZk2ZDSx
         rIFQ==
X-Forwarded-Encrypted: i=1; AL+hErEVEKW4jq2Y0DDi9QwOn9rdc9qJnt/RJFXq+77kCWF53NuotP/ZpjlI+33hGPYe8wpYtJQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uF1ITeNMMWck+1dj/cwZ6JUlnLVgBRvIZ52nIIjILc9b4eoSRsQ
	RjtfnhzIfPwU7ltjE+HPMs1JYwEzCclgXZNijSAALTTi/N4lypophhj7
X-Gm-Gg: AZFdTZfFMAep34PRtJvrI0CheWVmnerJbXW96mCbNALkT7w6zbU/kPuROrjSuUZ8gHk
	17hw/l0CBD/aojMICjmF5ME4DpF9umO5Wv8HisKH+xzfsVyoRd3MbyxHQ9hQYXByDUbzZle39Zg
	SGe4MYYHJbH01Af1vN+3hW8Cd/Vr2ack9F0vHxxHIYZEs0ejpkX6Pax0nsoMRHUfqeFqzyNSsAz
	mdPfsWnqK4LhOj5xOuObFZDOfoK9xSh0Ww5XTmnhYMoAzfk6RApY86uCUiWhwkmiew1KD3+G3gX
	32GwRpEqJ1wh7RcFphMjqnL2B52hPkPCwUY8Nf7vh1btKBW74/E1MW8vvjNGHKeAkc6qm4ZOuPi
	RZZa9S7BxU7jUz6khcKAousDtRyLd7WcOf4OnmKH/X+NLluhq88HKFYTKRBJYXjazpQBRVp7X3O
	P/N7ZRdUEfemUUTgwGO58g9VgkyboUD1n3fyzFB26wtcni6+icRjv71WOjBavJUIblH8xI1ydD4
	xOis9xlanfNDe0ZGx5I7EAYMX5xICCNHIkJg66t1uBE/Gx37ZNrpjWysf2Pt6ehwBRbBKef1TcY
	2Z07QAL3jEDUZ9J/0puZ++aMaZp69HGWx9gLgWR/BTaaG6S2BHW8R4Azbk0xytfrnStrQg86lpo
	=
X-Received: by 2002:a05:6402:f:b0:6bb:9224:d502 with SMTP id 4fb4d7f45d1cf-6be65e5a7b3mr1817986a12.37.1796853908516;
        Wed, 09 Dec 2026 14:05:08 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6cafc0ebsm1118259a12.21.2026.12.09.14.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:05:07 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: William Zhang <william.zhang@broadcom.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/4] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Wed,  9 Dec 2026 23:04:57 +0100
Message-ID: <20261209220501.433663-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHi4H7EHJEoXvEALrLZ4u_O8zTR4xXpTD6dDpKmF748qbBGJ3Q@mail.gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-4-wafgo01@gmail.com> <CAHi4H7EHJEoXvEALrLZ4u_O8zTR4xXpTD6dDpKmF748qbBGJ3Q@mail.gmail.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi William,

On Wed, Dec 9, 2026 at 08:51:57AM -0800, William Zhang wrote:
> Sorry for the late response but 6755 is the same chip family as 47622,
>  I suggest we don't create new entry for 6755 separately.
> Can we update the existing 47622 entry and would the following work?
>           - enum:
>               - asus,rt-ax56u
>               - brcm,bcm947622
>           - enum:
>               - brcm,bcm6755
>               - brcm,bcm47622
>           - const: brcm,bcmbca

Yes, this works. I will do it like this in v4. The board compatible
becomes "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcmbca". I checked that
nothing in the kernel matches on the "brcm,bcm47622" root compatible.

dt_binding_check and dtbs_check are clean with it. Because the binding
changes, I will drop Conor's Ack on this patch.

Thanks,
Wadim
