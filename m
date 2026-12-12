Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079754;
	b=cwseOeTgmz9exlegdz6z1/SXRgnSSRSBpWGbfSnYJdL0XxCBrmWn4J1tL1tqzoCRI/SF
	 YhpiOJAwvyhvghXxC+KImcRON5hYP3qdknuggqKeL7cQcsJQIOlFfRETK/YIoEEBibtAN
	 6wQGhEunh3rNIivvkxZCBfe7D8MFCyOt0nN1bS4B+97LbBPYyP9JV7pi8oJMJTXO3vsJG
	 iVp6sEHtWCzKmlwl6X2d9iQVqonwi+9nB+OevcOZ/4DTCvv/Dk2S0LAgMS4QnVXziP/3I
	 Wcj9/UvUzrOiNTuYvpKhPM0zxRfExu6qmGZKUI7gdNBadb/TzFOSmUlS2l1LzXK1LTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ssoXVSYsVnD/8rnTi2tJoST0u307tfO8ndAt4G7WK+Q=;
	b=vVwkbBzZbXJVxl4+Ef4PJ39tdOZRSrzemkY+wU4u+64vwNe/FKoMsLDJSzFIT2Hv2CgD
	 1j9B5U3Lka9pOfQG6OtHlzjDrzNg6s7AVNifKNoz+5I0jl9hIKXTTCw2r/PkEVhFnjvVB
	 4/qdtzP7UIFgsN+qbw/KGG40i/twCHRHJB3NdMyVs63icCOTSIhwakfs6V0UisHRfZOsB
	 OFXzOISZOFESEFqcKf8rqPT5D0C3W/+NKrZgTJJ392/Z1UHQcxN1j+yG+wOJU3vk8PiA9
	 FENX6wH4Z6pvTu5jnbaHYUmJHmHiNQY+kWRrMYXWp4POlrh0oJpC8ksTmCz88Nw6tbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbGW+bcM;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7B6606A329
	for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 12:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE7B6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbGW+bcM
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5272b99fabso258125066b.2
        for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 04:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079752; x=1797684552; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ssoXVSYsVnD/8rnTi2tJoST0u307tfO8ndAt4G7WK+Q=;
        b=xbGW+bcMf0oX90H4VanKRqpy4EGEuiLq0tNyVrv+bt1KXmA0qIzq2rX3hAkldRdQ4d
         UzPKSiTaKV19SXHXJYLdizoIOMIuwz+f3iwTXkPkT3m1Hcw00nhGuVDQPy71H3JxraRl
         fXHV2HjU1d9dlEBLzhluHZZ5yd8WdUv6Bx8F9nqAkntfDstXrQ1B9fZebO0pLpnR5wBy
         kbq1OvPQphSiDiJiwWfM/V8tv7uEgw8VAkjsYIsRxPaBh8YJwpb6ajxZk8S20le+1KWa
         vTVb25jY9TUaH72gG85t1U1h2Ynsr7YjfkDYqnN2LQXQ2r3/DWynuU54kUC+F213AbrC
         ByyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079752; x=1797684552;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ssoXVSYsVnD/8rnTi2tJoST0u307tfO8ndAt4G7WK+Q=;
        b=PeWlo5gvRw7pHPWhvPbG2+L/V4cvj6d3ege8dbKfManqcwKGa9NVoqx6H4yPick0Pe
         LDRXoaGzBIP0YlCel8vZwnQ9L8nPI3bf8bKB+b4tCVzB7enFHqeR2INhgOLUcAOXwBUH
         zMjKvbxyDQggPRV/tIAeqoHRa0DcXK2VBw3jFJfoYkH6wpxHJqDpTgOxA3e6ayPQ1tAV
         J2B+5HURJ9LnjOBrIGw3psPCjVXlCQz+X68M9qWpWRe4FiBAYqEiWby0VFms08T0JX/p
         +p4bq8KVNlBw9yhAc8eWdhfT4eij+dyGo/q/0v/KpVaCMjy+7U93mD1HFSwVCofjY6kc
         sCOQ==
X-Forwarded-Encrypted: i=1; AL+hErG3wkyBZ8tNfklHuOy9/ef7Qn0KrOaH+cf2L8AC5GuGqsurWt9F+WXx2I8miIYnChgToQ0=@lists.linux.dev
X-Gm-Message-State: AB4q+uHxBvpBtgR8Sl8yVi1Fd6AmClPBqf70GDklvBCz9IyQO9ypInUK
	824aLJ3WTrW0CpIL4+X6iWuV9YG98F5MG9tPx6zYnSpbNksqyn3fF2QG
X-Gm-Gg: AZFdTZfsily+QKUfYhpbYDKMw3JsbrqLlInTuh7ZJh5L2TbcO5OyQbOb8Zb4NpWAea1
	2sLyfPrgKqri/Sh5b7VqGsYf0DYyPpC+XtWklEP7T4dxfjfM3aPKjSoTsMM0WgItese9hltJKPJ
	19XleT3XNBhNpPDz8a5nlksjrZUKZBlMr4mI4utjo43Si9SRlU1e2UtaAG4ZyQ5pksAPRVevQMT
	dBdMRhZdQfsVf8uzFegDe0u3nQxCXwjJfTsXP7FQi3v+8Wz5/ZEhzpFtjZkLJYH9FdKZ7Uc2BWD
	PDO3xhjlxQyMnt+Tc1rV5IMYVHHaXVwFbtcKgoaGNw9abGt6ZLqoFtix+LBWRTSa+5PdXYuDUYF
	5dTKvnM6awgJp754kxkDNVwq+Bk6VMZhu2WngaecqS2GpGwHT3vcZdd28csd/26HONNDhRmaeLH
	vOC/dqX4XL5xvi7BAcUojH2UeMu6XSry+xONb6Opxml0WydBGVc2FE7+aZpms4PKTAr5fx3BICi
	tOksSc6XzR7cuWB6Fr0NwpZ7qWAZXDg2pbcJb/JHaB3hZZLcoEZO0TeYSYyxb+vLiglyR/ClHiI
	zjPrqae1NToH0AHdg4GT30mcZRc=
X-Received: by 2002:a17:906:c14c:b0:c49:9231:5518 with SMTP id a640c23a62f3a-c55edda97e4mr102483466b.21.1797079751922;
        Sat, 12 Dec 2026 04:49:11 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099265esm189985366b.48.2026.12.12.04.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:11 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: William Zhang <william.zhang@broadcom.com>
Cc: Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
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
Subject: Re: [PATCH v3 2/4] ARM: dts: broadcom: bcm47622: Add TWD and MDIO
Date: Sat, 12 Dec 2026 13:49:08 +0100
Message-ID: <20261212124910.1492548-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHi4H7GmEmaPwHnyWZZTF7xjt+rLzxRu=xnoM4boCWkEc=Sc0g@mail.gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-3-wafgo01@gmail.com> <CAD++jLkM7FfaDj2SMDYO=_Q2DJBTyhjBmpZ3cVnYwTJtSVJgwA@mail.gmail.com> <CAHi4H7GmEmaPwHnyWZZTF7xjt+rLzxRu=xnoM4boCWkEc=Sc0g@mail.gmail.com>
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

Hi William, hi Linus,

On Thu, Dec 10, 2026 at 06:25:36PM -0800, William Zhang wrote:
> Timer and watchdog are two different blocks in the bca chips.   Agree
> watchdog@480 is the right way to define it.

Thanks for checking. In v4 the watchdog is its own node:

	watchdog@480 {
		compatible = "brcm,bcm6345-wdt";
		reg = <0x480 0x10>;
	};

like on bcm63178/bcm6846/bcm6855. Then nothing uses the TWD node, so I
drop it and also the brcm,twd binding patch (1/4). v4 has 3 patches.

Thanks,
Wadim
