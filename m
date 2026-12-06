Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576252;
	b=w4dkE6jbQk74C7AZ5ZKVCAUPhsw4QRoFw/0Cob9B2b+EKh9ssVOrn5vnsYTRWMq7jHlO
	 ilUtbwK+fBcSpk67oADu3zbz5WXyYK2LPMJEcWITKeAUcCTsCjgg0zP5r2EKhjeVKRN8k
	 V4BWiYMOwaeTMwRlWqFkZamRjdcVN41WX4LPlXf3YtM4NyJSitGjRLYDiulVdXBgLRhNN
	 iJ/ThTPqBxhBJDqVwoavIGos8D798NQ/fKn36+7N2gQmLf+gKviGef9nRGtiYJVVgVZnp
	 T4p/wfs/dWzc7XnB4mkCgqzwJjhJ78tKZ1VZcl5pxOPNQSwx5yf4n7hP/V53ZOMpaOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wYrEz2WkFwAvQHEG67IfLrwzPJ4rQ7aAh5DPa6YAH1I=;
	b=XExjSUUIHI3rtvWC4CYUpEuDuOVPr7zf0fmsI279UiDbxLr+MJJNr7sz9/ebmYlzovg+
	 y/uvpiA1gi/RPUxzqLk+2nnRrSVYGCxL2OaLx293/fxAM3X7ZNrFOW8A+zfbh3nSCbVTS
	 4hk+Dy0VfKjQeeeKaFwAUjR66sLXcbtTi4efwFMWlVrWv+ugF9KKbZkghBF0qq1FNhtHk
	 CTo1iLhIbnjaZZl1EM4OGMNScIjzcvu+gEloFgY8hVluERkUYj/z86deTG/qthQdk6ZPd
	 NPoichXqBxpOg7OvN6Hvfcd6B6Bd6SRRlspmMaAm1AzoexOSO6cy1vfyNwiMDZpt6dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfzY6ZjD;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BAB5606A31F
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 16:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BAB5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfzY6ZjD
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so26213615e9.1
        for <mfd@lists.linux.dev>; Sun, 06 Dec 2026 08:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576251; x=1797181051; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wYrEz2WkFwAvQHEG67IfLrwzPJ4rQ7aAh5DPa6YAH1I=;
        b=qfzY6ZjDG0lLIzr4v7VCXEY8uJmgRmuRAq+vJa9QvSGXh9q5272PPikMN+6xcPnh6s
         BfdlC1JieqdjxKjxrXdBp0R9JvjdsNgnW4SKKUDpq1/cpkD/eRoOd1nb5bNwKyEM20KY
         jwk/c3vbA6F/i/e499x7Nv6I2Kbd5MMtkCGITL4CAX4AFsQ/8o/1AFkVtB6k9OnRj/aR
         /0LRf9okBNj5bAmtOS3xRZGKCusrtLCJIZVk1B78BbqCh0tpz8gXxQlTtN+Odj3cktJt
         Tw9eOYepvfBv0I8LTw/UWyiar1eY716RQxaZ7JpTOUaJidJvHujGBDN2mBsAD+4WV4xs
         b0hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576251; x=1797181051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wYrEz2WkFwAvQHEG67IfLrwzPJ4rQ7aAh5DPa6YAH1I=;
        b=dv8f1Om+7zdWUxDXkrtDcLn9+Nnr4dzN0/K/392DB1/qFI1TkmCg0sLqCU9uSRFSIr
         m43ejp6x7bjw2Fo4S4S45EozGrrVGOJkpSqCf8bNM0NE68U//ruTgBS9QJ/cfCf4SewN
         oJ3i2hdtuAe4yzrJcfNX7bfGjwxEPICj4+TrMBTy5tFFmLXlzE3jSJEqLPH3uu2gWoz/
         WJKUoqCKpsv3oKnGNXWP1xZ/W+Z/OWrHuG83JKSRudvlXDzjORiDU8j3u50sHUkF9hOf
         HLv3FMLafZKAyC6g1rqlpmcM5qeP+kW6uk/eILMvFriDwFfjG0lxK8H89J4T0BQpdAS5
         r1MA==
X-Forwarded-Encrypted: i=1; AL+hErGwQYMt0sdM4FxV7MHlrbHqOvH8ATtfWmodD+w1nrOBn7dtgnp/KBN1GUUo4ygO5EvroPw=@lists.linux.dev
X-Gm-Message-State: APuU4Z81hwOANOeeYG/xu0IHNRxwIoblIF1AwjxpbblfXEZOWkIig//i
	zg4h4TlTNrFU5A6yR5LkD69C7CD0cE7irS/OplTMTEmv+0Fs4vfJcE99
X-Gm-Gg: AZFdTZfcfSd6lLz1PaUNXLU2GuY7XrXuvOz4SNGrECB5ki8Mc4drjDWqVAVoMAOrO/2
	DEusL93Fwbf2KaIXcO0TlOikFZm5mF8Wr9wy471L99JPjpBPpAIReL1ChD0uviNdPysJJbBacXe
	iARBKcJQF1466WXVZrgeqTYYT2+JGVKOzMQBOHLgWJ99fsDPfgJzxOaHcZ6VzjFFyN9OQkeVDCD
	H6HyP0+6Q0qb0dJgnyDFnZKY34NNyFjt3uG6Q6GCg7Zw7mmHyZ1nugElvLad9RXqj7xg9gkuDZQ
	h8WPgDdQkmD1tEFEbgPrN5/GiDpXKimCMVrz6u8ol28OoXwY0KgA/ph2F/4cvnN3ApQR6AyUuz4
	D7LJ+7emLFzx9HEg4o0m3dy4cwJphpxB2lzc6GKMYeLDj5NMjDuHXlWaBx7kjuJB2AdgE9xJ/cQ
	xT3cmTAslbPMdFgP0iTYsHZ6bXDLaVVTZwoH2pLBlKQl5T/COzdX3hqB/P1yp/xHo9S3QPkcFpU
	+y5A0gGP1Sm6tm3Di691GjEF/WZd66qmfhrTqbOX3u5hLAUHVMSd2YGvS/0LSqOjfUQvQI5ykaF
	q0yqBtTfupOTRWHVYBTEWPCt11KSJulGLxc+xkeP2j+b5viG
X-Received: by 2002:a05:600c:c0ca:b0:4a1:dda8:eb73 with SMTP id 5b1f17b1804b1-4bbeb8d0c7bmr118596055e9.27.1796576250598;
        Sun, 06 Dec 2026 08:57:30 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm209205335e9.3.2026.12.06.08.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:30 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: William Zhang <william.zhang@broadcom.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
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
	linux-kernel@vger.kernel.org,
	Jie Feng Ho <hjf3108@gmail.com>,
	Linus Walleij <linusw@kernel.org>
Subject: Re: [RFC PATCH 2/6] ARM: bcm: Add brcm,bca-smp enable-method
Date: Sun,  6 Dec 2026 17:57:23 +0100
Message-ID: <20261206165727.71090-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-3-wafgo01@gmail.com> <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com>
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

Hi William,

On Fri, Dec 4, 2026 at 09:29, William Zhang <william.zhang@broadcom.com> wrote:
> This smp enable method was already added by Linus recently:
> https://lore.kernel.org/all/20261105-genexis-xg6846-smp-v7-3-rc1-v5-2-4103df2588d3@kernel.org/

Thanks, I missed this. I will drop my binding patch and rebase on
Florian's soc/next.

There is one difference on BCM47622: it has four cores and CFE wakes
up all secondary cores together, and they all jump to the same address.
Linus' code only supports CPU1, so with more cores I need the holding
pen. In v2 I will send this as an extension on top of Linus' code, it
keeps reading cpu-release-addr from the secondary CPU node, so XG6846B
should work like before.

Linus, I hope this is ok for you, I will put you on Cc.

Thanks,
Wadim
