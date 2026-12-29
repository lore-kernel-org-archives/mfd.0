Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565265;
	b=1fYly2ig6MmUw+jjv/bR52/34wNYT+vsY8SZ1Qqqy0AAc9uFZpc4K8rGwpLvUnvtpVVk
	 1a0TJXJLtCUZEAgdjo8HczeI+cbgKlpBNtyJvOchuRRr8fFTEcg0KYAe241XEJwluuhqM
	 kpVc7Rq+0Ca60nNceaq1cNkyps3vJX0nyS/6NIXS4bvZLDicd3bPFldjzHOtTRah/E2ui
	 OceP6kQmBPZAdr/K3Qegrf0K6oajK6/iCeBM7hoQZKMqAM76RFoCnmgia1Gt7nMvYfm43
	 zG5X5EOenpOuZaLRtgJ8rKwx9RjPeAzfLXDfoZ3+XOUfNp6Zyw2Rt2l1MzXJoqD4B9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565265;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=qhr1Np8jMPlByTHqsWRgqyL5dqiYQKe1K9wf6EKQilw=;
	b=M1pKhN/1bSOuy/nmDuUzF2/sTEIWG3vr9bDsgeJc6phw2XV2kzu6T9fHiBiZ9udh3Giw
	 NBI2uNrkz7G3bPvERW1u0jHSz1RN/YwzipRhsfVMS5n2vuY+SaxFFcsJ0kJrIjgDiPopQ
	 p/Qa3bZP+C7WuSYekSzfvfKNtXDv3+iyPXf+tDxlwyKilFvBVaD23vwBJ+r9ySoPfDLKa
	 eC7yCEF3g03P27leSdic0pkZ6AAWBlWhki5Wzz3DrZQjuDyBQP4QAiPO260bvxN9by107
	 lkhJ1Wa38sO12HbMXuR04yIX0sIKOdWa2Its+/CMMrAT4YyhrVLc4EBjqH6K3bbfylg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=C8Pigdv7;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE287606A682
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 17:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE287606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=C8Pigdv7
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso3957449a91.1
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 09:27:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565264; x=1799170064;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qhr1Np8jMPlByTHqsWRgqyL5dqiYQKe1K9wf6EKQilw=;
        b=VR3WOAR/xZO4rsDjbEGxk/Y6DgB2dFqAKYnvAGUvPurvZ0WIDIFzLUlgNL5yRb96rZ
         L6/fsVzixMtc1IBXGRWUmnB/B0MNLntqFBIqQcPuaF1glUGgGuU09bY1dpshKsItVJcI
         dqJcoV0Gey9HMb4Yb4+v3itU5WQs8t6jI98QLeJO3c8bdlG4dqBFcoGmAz5PuUWDPsmb
         kQ0UCmz8HW4bOGg9M9eTLlucD1OkUTj8g3tRzDM85BYAlzkvS+uBMuTYn8lEqSX5KU+o
         0PLbDKgmYFmcu5b6eHXhzn2lcXQhs6PnvDvGNCxImjLOIfwVt/PHHG+Gm0DDKWb5wNXa
         bweg==
X-Forwarded-Encrypted: i=1; AL+hErHIr0J0XnXtg5cYOwDGbyVrf552pD/xy4oRtg+tG2ZaKEI9D44L3Bt9aMVDaMBP2MkRfRo=@lists.linux.dev
X-Gm-Message-State: AB4q+uF41bgnr1/w5iRO5U8rEuR8ilx18eOXHVy2ZwZ7HS0z0eOZfGVV
	5pWPUCvT/wJufc7sspg5m6gbDUTUMlznfn8xV9yHMTEa+R0GqqcKWYFWcE5PetaQfVNrpWt0DRf
	6BX2aLuMlpIywfceAOxH5sMT5MTKBv6T8K/Zz8gdEH3egUvRysoawOhgwrJXE3+N8Wb308DhZhC
	8zeyYl2rS7LRz8p680LTdZubmZ+DwaLdPR4Dun6Ogybt+y6Dejz4f6hje9VfL17q+VGj38KjZFF
	KI4Gsf5NlqS
X-Gm-Gg: AZFdTZfbYS3T1Z18n6dJ2A6YcoEG7pDNsNe9iDZIknnv+k0pLbUwgmN2YBb7hFMjVbK
	O3HGNIYb9YhTeMD4YYrqdrP0o/9x7TqSJlOtjg7C/Mm9zZDbIRE58ewNMLHO3PpoSG67ccSLjDH
	RMkTFGaKHshVfaF9myy1k1CHRE+GQb+rwGMgydwzSGcc8dCR6H6WUC3Gvbl/cw6bxf7erMbMtF2
	wmAWIRuhPoles0ggdpboVX8yCC4n7tbNCnZDev9DmRCfGkxWBxbmnhabRCFjNV+iF+cxRPBWlv7
	7/Ze+DQ/TeZc150CkCwwv72YQSKntHrLShJsMXHkwwq8H8wBRLvOUtPvaUAPL7Fa8VX8lJL6xkv
	nUuCJMPMjbzZex1ZjniI42pmPmXw1yG5KDX9mvIaBBCMgD7YtKX1ArSNjFY9yIhuNMyeA/mn5FB
	74yhckMdTGg05gUdfyXhLIC4WB4UEgdR8wy0xj2iDbFhmB6UfCvFyTZA==
X-Received: by 2002:a17:90b:4c52:b0:3b9:a815:81dc with SMTP id 98e67ed59e1d1-3bbbaeb8447mr19052792a91.6.1798565264084;
        Tue, 29 Dec 2026 09:27:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bcad8ccf9bsm1299282a91.2.2026.12.29.09.27.43
        for <mfd@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso9174104eec.0
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 09:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565262; x=1799170062; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qhr1Np8jMPlByTHqsWRgqyL5dqiYQKe1K9wf6EKQilw=;
        b=C8Pigdv7GtpT2NY3ikm/bIaig6K4wvuR3jyX6nR6uC2kQXlWJ/ldSqllUXaZcMx/pA
         tiU7VLZv1hLmy4QHujI5mKIL3IfGk47v38SOEywqpdRQJVE9xnZbRHOqzhCORxHGE8MG
         aHQmJ8xrIJkk+qC617DdFJ/H+3xREsADihc5s=
X-Forwarded-Encrypted: i=1; AL+hErFHChwXOx3xvhaSMBkjs9ETlxK4OsGgjunbpcq4j8kNayFeVxzexT7qLQARMHFkTr8ajE4=@lists.linux.dev
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr33446868eec.28.1798565262220;
        Tue, 29 Dec 2026 09:27:42 -0800 (PST)
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr33446821eec.28.1798565261491;
        Tue, 29 Dec 2026 09:27:41 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm79041007eec.15.2026.12.29.09.27.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:40 -0800 (PST)
Message-ID: <a5443e01-c444-4437-ab02-729f94488006@broadcom.com>
Date: Tue, 29 Dec 2026 09:27:38 -0800
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/7] hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
To: Ho Jie Feng <hjf3108@gmail.com>, Lee Jones <lee@kernel.org>,
 Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261224073316.285601-1-hjf3108@gmail.com>
 <20261224073316.285601-7-hjf3108@gmail.com>
Content-Language: en-US
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261224073316.285601-7-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> Move the bus and device numbers to match data and
> add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

