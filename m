Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351041;
	b=1GnYxorY+5Rq6beBHAZ5V4eZYQDVzHCxsNcnDM3OeLz/CM3RVF9AI7/vdeE3HbJw2VQJ
	 C5/viijvnkWGhgdUcKcB8++tJafb4ieL1DrAu7l4Lk2CYQ71eqGVyC7z36CKJGVTwty2N
	 joovVfsYReZwx+DVUxIunEDBf/gBygt/Xg0XcABN7l1PaSq60lCd0so5xBCxz2qU1DzvY
	 jA14jef1o126eGBJ/rotBq/ZnVtltvuKx4Ry8bj9aKkv6AY2hGMCfVnv+pMk1DIJ2NcnJ
	 3hhMYm7EW25hGOPMYga5p4+XURyaC2phm6dpEQTpM5LF8Q9mQMe0vjMbXmeoJauhDXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9jkweRuu6IrtqlVtyZVU6MwpCIMopcNtp9DmIQyb7C8=;
	b=4ZU5LvuaQjDd9copLQS8YrlIRz8SNarSbc0ArdEaxojwMvZCpHRnrPBQfbXVMIVwJblI
	 WgaKz8AStt8Ev54YmWVuZ0f79P4yvuJ2T/5iaKpI/A1WxleiTe0hFZHY2nCprVtAU2Oa9
	 V0HyCCp368pI0zQzhvwVe3q2NkA7ZCpSioY+JFaPOBltt4cXI5YWo6MMyLnyhNDQeleZA
	 wAUUAlCifbeDE+z1C70OR1vm7gQgMyM1mwIkQ5JFWsIRaso24+/vY2T873d3n4pUCWrrp
	 y12wMDUhmWdWoKgIgb9T3QtJ59dRA0a9GBL79Jt/wVpwWUqDAR7HbisiKhl8qL0BNcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0K42Bflf;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87699606A332
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 16:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87699606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0K42Bflf
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1360353eec.1
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 08:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351041; x=1797955841; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jkweRuu6IrtqlVtyZVU6MwpCIMopcNtp9DmIQyb7C8=;
        b=0K42Bflfvkijg68OXybWYzELb4DkOaPv8Q97DsviK08souItjVxpnhgBd3y+tfIYeq
         QK3aBTks9gL/BmKsAICxNnj89uH/J5dodipel/mkcmyRcc5l77Sej9h9xDmT7ufa+dD+
         Ajn/KWFkL+kDVdjQqXbE2yk6uPKruTRkzmGVogwD087yMxcZuRYioAtXWL7ATENm4w/3
         d82PUs1x7SRxL9aM2fd4tq9YJo99+OsXkjNVRW9BuvhCrkH8m9vhls/mn9FnHOYv1wbM
         5cf5kMkNOrRQ9S+M33dpGhsmx1xAxGHEoW7XxRMhOmK6WIQOIUm+X2PSh2+zp43PLmH3
         8xQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351041; x=1797955841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9jkweRuu6IrtqlVtyZVU6MwpCIMopcNtp9DmIQyb7C8=;
        b=DUCIzPJG4MMgyY2heZ+Mu1+z2voT99RpK6/q4rwKu6Ee5ou+snUCgbPMoFoe4D2QaB
         ydFbijH9Kbbjj33yHZlYnvsi0CrCviab5khYJPUQzoUf9N7am2p/NpEZWVz6ZKPomPI0
         DV/mmVj3sgqtPBbkvTi530R3Bd1XtCs2ExGI2ozZWLixJJagDnN1nn/+diQqqijon+Pj
         1DsIP0Dlzp2BOxosXD6o8fvbBN9LfnBxQ+mNBYuz9ecMYHAhPYOa9cpCvyhXEJrGqYqs
         1yDfDcgdEvvudi+TwwvjC0HMqG+ygTWeojca9BfpYGnJ0qzbLWo/JGGHqoxirF5PzN1Q
         nIMQ==
X-Forwarded-Encrypted: i=1; AL+hErGKUV1sg17bkm7RWBvP63TNrTjJlkdI8hxFI9rfxskPS0l5dnznpO2LsLLhdoiP07C4cfM=@lists.linux.dev
X-Gm-Message-State: AB4q+uGyuo30gVbFT3So7rrMxodF6G+oj/+EY1+3TgCJ6S9G93lWy3ow
	sg9812GeVCgKC2IWei/oxvBO7BQ1CxbgSRUn9JwiW2OnAIzfNXXiiWbt
X-Gm-Gg: AZFdTZccdlsZR6W8s9jPWbmJRD00Xa8uET82KGQSUhZLyJGVJt9iQfQokV6WWodx4xn
	kmIFxG4z29OmQuldBs367sq39jzu/6q9w7s2OkybEpArqlu9CTuoobDLVg1JXBI53kamIxsudKd
	CC7CdYTv3Vy4sJN1RrqjHjVnMGOFh7R/Yp+qAwExIMZjkjkcUHnN0K/FBY9hA+Rory5vdJqwacy
	bjrlOVB8KyXRi3TwTQ0zLeGkJQysmjW8IBC3jj/H8FUEHxb4aKe1GNu7C0wparDFWlmvax98rDd
	FUNqhfKT0Tyb8LPMD13HdAagsuK7LqIZnGfIMCKZJlePZquleWiioWuzqK52FYiZFLnZiheO++M
	8JECGPJn/YL2oV1bKtvwsnRZU5Lhh3q6FBIo3+mOheKItUWJO4SLIkHnb8ZEldFAAJIsAEmbcra
	ThYLO+Ed8SZ3RcWYHRO7HiUdcqRGdp/SGLiOJW1GRsr8JJX9VJs7kdty4ZAyH0L4CFJSs6bqHUh
	KGDcwrtAKxqQ8akQFqo8FPr6oi+oSBt/9AslRLeMU+JBizp3YhwVj2p8+sewiStEpcDG/FdVRCS
	s124oPKOJNf1uNtMODb1ErN35LuRguJ1na4RkHwUQbg9BEmctYTJKcWnrZG4437hF9sk4Q9rZi4
	=
X-Received: by 2002:a05:7300:8ba9:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-389fc4bc94fmr11792664eec.0.1797351040525;
        Tue, 15 Dec 2026 08:10:40 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.10.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:39 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/8] power: supply: bq257xx: Add SC8886/SC8886S support
Date: Tue, 15 Dec 2026 16:10:16 +0000
Message-ID: <20261215161023.2055073-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-5-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-5-jerrysteve1101@gmail.com>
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

Hi Jun,

On the SC8886: the charger reports "Southchip Semiconductor", and the
charge voltage is set in 8 mV steps (ChargeVoltage, 0x04, = 0x21f8:
8696 mV for the battery's 8.70 V). Details on 6/8.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop

Thanks,
Weihong
