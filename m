Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696377;
	b=QdEjvt9IjH9mscOFtC8rCsXsSQYknyc2mTgEDUV1nOVOqb1U8gJYWo+JHwsBukP6OigH
	 dw0szlnfHU3AKRGPY809gUgNyop8/AzL4hlE+NlOkwOQKz/Evvu7PT7z/WKPGUlAeiAka
	 4iyW3Q6n2z+BTFuEfcNxmajjDR1tvcboq0azileEXmZ95urrHl9rii6YV4Uo6DYiBE67t
	 OWu8IjFvm2VzNMh8EmYLtSXrSHVZSQ6cNdXOeAzKgk4hO+PpXgIiFWmBO9YtwPXJAHnJq
	 cKBVlfoZaXPLJ4l4kukqfl7wQwHFT8u9r/ETDsP/x5A5bzIXkq1f5ijum7mpCBeyt6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yn5gR3sGwgD9o/lI0PR6QDzvdR+4gVooCstomEdzWdI=;
	b=KtcDRycACPhwdS90PqeZ2qecQhPF14itFIzYhWrZkyVhrW6xGGPpq6XhIP/eVXKnfXS9
	 jY7zXitKHp//PFWh2iB5se7xzlNR24Rpxz/RqHAYpfkn6colIwh2/EO7wIuTYMjMzYMCk
	 q3zEEdOHZxEoJg6xiCaCsip+ef1sv2qcWYI6NUL0L+K/gEfhAGv3yuVyPjkRon8Xu7KWT
	 qPeKqW31/fCmZk6JRl2++jdEMp+QqCwCzL8b0CqEKJ8aR3KP1VKdJoibcR9VtIhPmXwoz
	 gdg+LmNenT0UU7EFP/fYsG5kZO6IWipg3Xqb7ddjdxnR//uzV6Zh9pFnp9tJ5DnLUEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ce7LZPzK;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE13606A333
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 16:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE13606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ce7LZPzK
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso5105459eec.0
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 08:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696376; x=1798301176; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yn5gR3sGwgD9o/lI0PR6QDzvdR+4gVooCstomEdzWdI=;
        b=Ce7LZPzKV+9HIDU9mF9UvAFqsjpuVlUqT324JxZQpqzToyVCLp97eBAuUGxmkC11x6
         f4+ZWqDZob0CVApHvmDBzJUwozCoaJGS+pSvyTc/ani96erc5y8T9nc1rp4mw3rSbaFt
         +cBOacXuBSZciQThl07/i4v/JuhcbGgP8RXqVxSEqg55VS3oWKQTpbLwk63LztGYrK/N
         TNe2CXDpiP2YqdHhK6H12ysYyARYnOI+APda6fAWlWC1YtTkjOPk339sI/Cs1aLJ6m/5
         I0hguRMkTY4ceLaT90krQEPOIsuZ+628sH+eJsKcOeQxd/grG/Ae5RVMzksWSjDFWPew
         gwsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696376; x=1798301176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yn5gR3sGwgD9o/lI0PR6QDzvdR+4gVooCstomEdzWdI=;
        b=opVKEjBF1kM5NquncazErOcvr6UV+02vRfmXPEdn71I0oE1NwPCpk5RUcEnFQwNBis
         QltjM/DaqJxc51QiWz74HGTNnVgrYnb/sZA4Lydb/Nx+x1PzpTGsnsjH00Nby4f0ZQqK
         o4a4gsSC4FRSTQ/g6/dy5k3AY7/558MOBs2YSRqDhvqo4XwmMahopRHKTSRXGXLBJXGT
         RrVasSR9XpldwIvJdZR3ZMCwt1crI4atZagHUcjg8hjHXdV3iBLT+/mm9j4kApMHthU+
         pmT9CNTKIsgsahWlz5A2f9E+Vgeqad38nneO1q3sEGSKjQlZ+U9jI5CpT+YLiOd7OnLx
         9nUA==
X-Forwarded-Encrypted: i=1; AL+hErEXlc2Dh1YrPPTs6fmZS66vokqbuk6wLmshBeUZeURltQTqyAQO+qGuZoDALo4MjbksgKI=@lists.linux.dev
X-Gm-Message-State: AB4q+uH5pjI2mHc1oPqSXY3G69q9HSLAeArRcA5U9wheMJoMUwjmxPEN
	sM02Zhj62jS9OU9KVBbgzdHAvJGcKGlBryA8TJBdwZWHI0cnilD7VRAh
X-Gm-Gg: AZFdTZfKiySymMUyQ+/WOcLEW0VvxmKv4e6jghz6rQhsY1FXwrBxYydLeKFSdiiYGoC
	5c2bC29NCXTgRfJprkDOoMfU6qV2ywdfFGKXGtVRCJu7eZrPifNN7IoqwcNKY7xRNTU//ILClCB
	zmTKXoj7nvIohIi0z3uYys9qrv1oka2Od7qN2nEXzX4NuXi3X8QSCon682WVFMXyhRloqwtcR37
	zwzWJciiiil1I24/yzTqvxkzosl+DfCFypYC43eORnsEUhjdPiuUXznZsA1d8AqY5LEzZB2rcJL
	/E6+SZ6M1mB/5+bTRUYX38/lzphPwJ5OZ26e3ZUOdfbc8OV6stqa1QULDoPXnqzE7eJgziv/1wv
	g/iQGql4iR2T4gtDQ2CaIL0VNC1ChTniuHK1tWIIwbsEkDhDqWcZvthRFuDgYiREyNQjhei8WTO
	DLcPk/MoWnt0lTD+qAIin/7J2TIuEt7Fa9fEGMs1oJwWXyf7CEHmx4eACILw+qR8u1LczxGobI5
	BQ+pwiOlh9OySoxKZey91SeEsN9VfgtqPkHTePDWE8xM4ztoSoDaF/PriQdshmYtpwrx1YVXdBK
	CcoHDYxz9PK0t2IOkpYVtZMd870yq7+ZRd+vnqdxMzg2dLYyAIhgXYQrbNtXBm3oYaR3ZTTbWUg
	xnsP2gV/AmX6ZKNwet3zY
X-Received: by 2002:a05:7300:1495:b0:36c:a42d:9bc9 with SMTP id 5a478bee46e88-38a9a516990mr2840175eec.25.1797696375889;
        Sat, 19 Dec 2026 08:06:15 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm7640315eec.26.2026.12.19.08.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:06:15 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Quentin Schulz <quentin.schulz@cherry.de>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 2/4] mfd: rk8xx-core: keep the PMIC interrupt disabled during system suspend
Date: Sat, 19 Dec 2026 16:05:46 +0000
Message-ID: <20261219160550.2496966-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-2-cb12621c1fb4@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-2-cb12621c1fb4@cherry.de>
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

On Thu, 29 Oct 2026, Jakob Unterwurzacher wrote:
> Disable the interrupt at the end of rk8xx_suspend() and re-enable it at
> the start of rk8xx_resume().

Tested on an RK3588 laptop (YourLand CodeBook, two RK806s on SPI),
v7.4-rc6 with patches 1-3, upstream TF-A v2.16.0: 5 of 5
suspend-to-RAM cycles resumed, RTC and power key wake; details in
the reply to the cover letter.

Tested-by: Weihong Guan <weihong.guan@gmail.com>
