Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576266;
	b=hd3/JvUE42jwaDEIY/Bgs4OP5pNf6xJ3DrY/5LWPI1F/bJADs7Y7QnZdn+A0nVSZ4MBA
	 9toBquPi8g82ZDjSbKRFSQT1VfEfkZRkpHjMnlHQ66fNFxSBpfvr1ciVt0eiogUunsvKg
	 gX1NLW3YFnt1CDAi/GdQkob9i5szF9kzntSl8LfCSFH3el/E41tNmz+X+eRdxCjkVNlk6
	 9a65TJD8zcW8flsFjVUpY9eNsrzEDR095+qdtcMxt1s7C2zoeaP3vdHNn/3nH4kiU70tp
	 7JZp6BJzgMpVKsPBWu+x7LNyzDzDJcTJUqIzYjnadOXeRVvMUuIObJ0ba0liJOWX5OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kvSkOUSRFrGWbeFSDZWIsoDiPyDzoSDBkze2rRTo7PM=;
	b=wxVJNZhCGkxS1dEBEWHs/bPapNDAPqONuxAyQAJqvhBrzpm2jCn359hin1FbiA5baWJ4
	 52DjCh5jzawMQ+lbBhQnd/sS9EfBj97rm5NA0k00yQ+sBSHqVm6rgbvyfaecC6gjKnWnV
	 /bVcnzxrgLmkIdfLNSn4RCGCKWAsESw74ZOuqxdlz8LtNep1rsQLQ1eEzMIZaFKryLW9a
	 WW0aC1gzmkAIyyNyhDzMqcsgXIHWQ9wbiXUv+wGjymCKRAgJB1r0w8HyM2TSuY2CP/JIk
	 nd3gffrq2K+V7Ha18lvDGGxOU9t7o2WIrhG2i6ktqL+HXGQY43Wa498LyH2yZOEQ/MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXjlKllv;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD8A606A321
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 16:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CD8A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXjlKllv
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso22685765e9.1
        for <mfd@lists.linux.dev>; Sun, 06 Dec 2026 08:57:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576264; x=1797181064; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kvSkOUSRFrGWbeFSDZWIsoDiPyDzoSDBkze2rRTo7PM=;
        b=RXjlKllvZgQM6r0Mlv291jvW7uwByhSRnAYiOijR8wbNvmU3jQFYrJNx3dgTJ01PE2
         /3oAPuG2apjIaDl/4ve1O4IDczuTQhRZiAvj5zu5YPPkcMwxaCR/vqTN2kLmrNajlEVY
         V9wbxMef6rnxbQjtZGNNCY2XK/J118RzoKTn1DNhyGHvnvsfMPF85/9uAXR0B3N0UGI6
         F7VTf+5Q7BDmLBJ+rR8WuMzbCmOrFiIOn4185d3Y8UlKtaYM20/1VOYbG+tzAsDA53rt
         oP6zBuX3Q2pM/Amm3Ip4FSZW6W9Ijn5IBmIrpLnyv2KRw0cQVfGxoeGY3g48dFRE+Qy7
         kWkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576264; x=1797181064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kvSkOUSRFrGWbeFSDZWIsoDiPyDzoSDBkze2rRTo7PM=;
        b=zv82WS3QUqvD5q732NCGwb+obeIhKyKoHtYmx4tv6NvgkA52nxE5JPu4zh2esHGK5v
         tgFO4ESsbOkPNFV0DTQXihGn4+JUHeD0cTNXsNtlNRBZsrDTzbQa+vT98XIFdx0+FA44
         aRizamtzHzws7E4RTdrMf/8b0DpoRgKuRkWhb64lNuA/wryiBN+yvXNr/rJ2ttrP/srx
         Ls6kr0LfnFVXD028XryKSPgN8gBU50jjksugtihciE9A5EuSQHU+mEKc9kMAh2Lx4X3p
         ZQkJgkZIcHyYcg/zRYPKzevQH0DF0XF1fJBYYUpb+3gk8qioSDkeGdQWlntuqgZeVttS
         aMBg==
X-Forwarded-Encrypted: i=1; AL+hErE3Yk57N7WhUgtHUAT7spLnRgAq2AXqO/lp8BowYXUyoyyRmFdiIKviLaItEG1EnrE1bjY=@lists.linux.dev
X-Gm-Message-State: APuU4Z9sRno/6kLM4CQviUJZZhkeuPFbF6gADkMQx/r3fOnwJpqqbMqb
	sXcgWyoybw5bt9Q800PrecT0OFoHAVQB7jMF0+UqbTWy6vtHbeZdpSoK
X-Gm-Gg: AZFdTZd+ejDuw9vqxcWLPL1l3KyOA2V5PObfkU0WOT2xWKkLX6urjSRGSbnIq/h0bga
	zknvSBAxmzZ7PGQ2dhmrIykcmbbM/6LVzk2u+oY4SCrFlOa+0mTtODKBHbqmxjW9he0o4FKdFZO
	X3IsHclPZgW8/FhOV8D40NEWQeeRTzzk5k0i2cQgkralFHmdokfzl5fzc6rcMnfpyY2jXDJMGt6
	NtC05ezHimreyd5hfmxz3W6W4CJW5fpI7C3gVPCMr2zrn9gwmP3VTqRmJ8YLRKrI714eZWUXrM3
	/uSDP7UZ2i1ShXfh4r1LD6TamDAjyrSU2PnFhQhp+EZVFRmukjRjCUa22+Lt6qe4DMAvlDeoVaf
	hWdJQC6hy5py9hdqTD90lWqIReNtWelwyKED5DfLGJ/4ZOr6j+U6tNDEpxwdl2Z7eQOtNUrs/g2
	0m7ccBJqloTgeESkWK/l4PzBI/0G/qzp28Nonupj0vZQw0LvhdoZyGNegvVMrEoSK11rI1ywWL0
	UJecmLoH+XJOLzZoHv31jqPFqiyO8KR9Iue/ICbjBkX2Xmq1+QblF1WxpCaEPXbXRa0FgalWiwU
	lh19LtYNhLih1vOIfJ16Xi+fSOE0DmqA6xwgvXPqY3gfdMq6
X-Received: by 2002:a05:600c:8b33:b0:49f:e8bf:8f9b with SMTP id 5b1f17b1804b1-4bbeb6ec9c5mr154081315e9.4.1796576263982;
        Sun, 06 Dec 2026 08:57:43 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm302538485e9.1.2026.12.06.08.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-arm-kernel@lists.infradead.org,
	William Zhang <william.zhang@broadcom.com>,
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
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 6/6] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Sun,  6 Dec 2026 17:57:38 +0100
Message-ID: <20261206165741.71133-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <aadc4ebe-04e3-40d5-89c1-7ff9a948c036@broadcom.com>
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-7-wafgo01@gmail.com> <aadc4ebe-04e3-40d5-89c1-7ff9a948c036@broadcom.com>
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

Hi Florian,

On 12/4/26 10:01, Florian Fainelli wrote:
> > +	local-mac-address = [7c 10 c9 e2 3a b0];
>
> You will need to figure out a scheme to assign the proper MAC address.
> Can you use a NVMEM provider like what BCM5301X does?

Yes. The MAC is in the CFE NVRAM in the cferom partition, same struct
as on BCM4908. So I can do it like bcm4908-asus-gt-ac5300.dts with a
fixed-layout cell, I will check the offset on the board. The
local-mac-address is already removed in v2.

> At some point we will want a dynamically parsed partition list, does
> bcm63xx_part not work here?

As far as I see bcm63xx_part only handles the CFE imagetag on NOR. This
board has NAND with the same layout as BCM4908 (cferom and two pureubi
firmware partitions), so I think brcm,bcm4908-partitions with
brcm,bcm4908-firmware fits better. It finds the active image from
brcm_blparms, I need to check if CFE gives this on BCM47622 too. For
now I boot only from RAM, so I will try this in the next version.

Thanks,
Wadim
