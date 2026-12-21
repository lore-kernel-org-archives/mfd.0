Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855345;
	b=vlKM/czllTYQWjQWGsJuCTAJvqGUBCvoEF736HP33HWNKsssx2msIDUy9zgXsqZPNRNp
	 x5yEiaOKRIiWaG15TnRbMiX+jHrlwT691x7hVTG3JcTslPGqnjFlwUDm21KyhZqaQUECf
	 EW5sp2Z+R9wcNh2XnjImXRTDazdgbhyskcf6SsYcdBWvNSIGk3QmBCNDsm/GFcj49MWZQ
	 MZx1P+tOHTXOmIwaegBrS0wW57ases1aAHJ9SPuU7c78BtAkJUXXVFLa4LGDAV3NqYGZf
	 iqkBbOaxPDbZp4MY45dxcXo3JZJytmu35Ayr/T24wbj7y1vGtBTgusD8hFAXwUCgJ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=0HDvu2aDbN3nQIO6o4Qhd30QUTG1ZF+NJdnNwfsnSqg=;
	b=dINr3IBi4cOuahFTdhHst9jiOcVCPcKMYe2hKpg3GwXWul/B9p8zorkrfcrszs5WVifa
	 raLg6EweDNPoS0I5lfQLfLf1/kZrTdVR4u8bFtRfbe1vg5d0ESD/nexEMnI184qNrPrBH
	 qqqiUblBUCyirDQyAOq72Hc4WVI87sjhV18riBcosI2Fsg9OyFTRtoY0wb8bzymWp/hXQ
	 FKnHL8dnQ8ZlMHLDjDvMStdhesyUYvNXmYo1FBY49EtYCr9bHr/i2xVKsRpJ+wEy4koDc
	 T+soLOCemzV9UymmMX3IyHl9EE+bLLGtQPXYZcGldG+4bbBHlZq4LgHOU2WXgyGnXtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LYmbaUza;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EAD606A332
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 12:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9EAD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LYmbaUza
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so36515365e9.3
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 04:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797855343; x=1798460143; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0HDvu2aDbN3nQIO6o4Qhd30QUTG1ZF+NJdnNwfsnSqg=;
        b=LYmbaUza3uen7c5P+yvecoNUd4H23MkrPyImE6Y6tCk5GeBV3CBYzVCOpeQdjUM7yK
         g40m/h6L0j3TiXSMpczcrUWa/xA6uChSv/m4gSbZ2Bnk9oFeObCH6up805DfIwlv+BC4
         NBokQ9ZCH7f6pt2Lz2FlTIOVfnZ/n4f3akYc82550qSE/xCKV3eYrjT5jbPhlGmLMqp6
         TcNEI8qXCCp10sPFeIbjnUb4izVeym6FQim6szr84Ija1kl/B8X3QohSY2+j1ZzbEo9L
         Hbim3EzxebJG1DisYsV6z0p516XbOyRkoHlzc4BtzqOJuUIB2PGHsPUvLK31fZHAyOqF
         O1nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855343; x=1798460143;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HDvu2aDbN3nQIO6o4Qhd30QUTG1ZF+NJdnNwfsnSqg=;
        b=dckBKfNAHPleH75GOel071TblU7Z9jOtz34jl5GpGElSV+cHB6rAdRrJJm3/wegN/v
         ku0rvAykzud+rLYmYNauVhNxreso53F4a7TOnlyLcXpfH6gdvfa1nX9C4axYaM0mNFBi
         x4SxWjLoLcZSazlfVqWkj2SdRJrIBaNx3leVrjG0xtGVhEODEWCy7CTukVpH2CUGu/bq
         VcTzljd+ypjwirbd0keYTcWZu2yaY/xgO6G+Qr/+LskGu9oBRmLn4/8idQgaqgzTo1V6
         Qx2uJMrs/qxRX8yQ+GiNv0P3K/Gn68VCNg/Z64DsjQeHh4jtyTWKvclYrBcZ6ZJ7OcZd
         Sikg==
X-Forwarded-Encrypted: i=1; AL+hErHFZpwgPEtlIdbc3NpGpcwTThFuRd91N+4QVNKLFGjWi7f3HlWMv6bnrcGeEvw01QPDG3E=@lists.linux.dev
X-Gm-Message-State: AB4q+uH4GjOsYfkfmcg+GjgvB7EhEIXCxASS7uPzX/Lu6KS+1UWVl6AG
	X4Q1Tn7fIIhrIuxYHnOeZcwiOz62SDwY84wLT5f6bAjf78ayXmAsnSVPPiWwDtmrGgE=
X-Gm-Gg: AZFdTZdaAtAF9ktoJzjTWy9QDW/UzduFromdX/F94tMzsUZnGPCzrXB6mBAdR3c4Fn3
	9faPz1PpqEDJRRP5GC33FjRT1mMczCNZNWfURbxeOza0ihC+1hQJAZUdxwbO3eZzoWwxeIqR3z+
	df7VzFB25BSUyA84n843/wTpR5kaFwhMRW3pWRY55qXwn0FVH8cit8Crw/3I8tHc9KAHn91j76N
	D3Iqvpgd873HUxYAVBDJgVZTtnyYQ2IpmDUNKxmlhFT0NUtLi2JYDpgwOy0Hjr9vuozNpGp6Zmd
	53f6IzAQ87NIrgqlM63Z1h+kf4WyhwQk/Mmg7r7SskKzzZ27b/3yN7BMbQxNq58otwhf5vPbkWB
	g3CdQh8Fe2x1WJCIpCkP/QPF4rK4WGJFwJ7Tc2M2rFF2wSY5xlEACSWME6IsR1PMB3Zu3R4wXuS
	KMFr20U6DDp0k6dqiIRtv9dvtf+VNYuOgTH3goGCPh0uATlNzpANr9kQ+D+yBjX88y2cnj5ufgc
	zuOj9JshYmUnhoqio2/8pQeowg2e+xZ+ZUI1qOoPa8Dcuralu//cq0eYwtoe7j1RhlMrduOSHor
	1W5TlldzuAltq5MatZt+4YN0g4YED/AYlmsq9cJIMQbADWThx6ycZViDAMlhhycLScFwFp+8Nd5
	F
X-Received: by 2002:a05:600c:8287:b0:4bd:c7e5:e458 with SMTP id 5b1f17b1804b1-4bdc7e5e57dmr20519605e9.35.1797855343064;
        Mon, 21 Dec 2026 04:15:43 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm130454635e9.0.2026.12.21.04.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:15:41 -0800 (PST)
Message-ID: <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: jiangtianyou189@gmail.com, krzk+dt@kernel.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Date: Mon, 21 Dec 2026 12:16:27 +0000
In-Reply-To: <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
	 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi,

On Mon, 2026-12-21 at 00:35 +0000, Jiang Tianyou via B4 Relay wrote:
> diff --git a/drivers/mfd/sec-irq.c b/drivers/mfd/sec-irq.c
> index 4286280..6f5d2ac 100644
> --- a/drivers/mfd/sec-irq.c
> +++ b/drivers/mfd/sec-irq.c
> @@ -487,6 +487,7 @@ struct regmap_irq_chip_data *sec_irq_init(struct sec_=
pmic_dev *sec_pmic)
> =C2=A0=09=09sec_irq_chip =3D &s5m8767_irq_chip;
> =C2=A0=09=09break;
> =C2=A0=09case S2DOS05:
> +=09case S2MPB02:
> =C2=A0=09=09return NULL;

are you sure you don't want interrupts?

Cheers,
A.
