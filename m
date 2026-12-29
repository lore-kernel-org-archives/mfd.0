Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565201;
	b=L3oadkwsuoJW4QfK2FhLHnW722HNiIrHtJ87rlcIeKQT5PKoKe0x9kDblcvoEV71S0Dd
	 6zv1Jz7qHwDlZ8qHbzZKhxBp807rKs9dmqY5l3BQox62dEepnqBBcTUZLEI2G3CCY7afR
	 UIIOacnYfQO28LpMohLDnP7aGwisDHpixqQs+PIDkziD04azzVgDDE0KbGH0vhg8wfORh
	 GCkNbYwfw9qZ9nGIi9KxxdCSaZxgshV4SqZKpnu9ImvnMYaht/i9fuW/KZpO00mllwH60
	 /Gm3IFIcIyKIBpPXoXZVK6bAgWyBMbGaDMN51a5gMkTtpNziOuRrMxc/rI8J9HQhtpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565201;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=;
	b=UC634De7SOl/rTOc9Gs9sYK7VpPTPYm0E/yaG4PCPY8K9ICNkANkOJIDuGtfWFt2pvzK
	 5avIcotjnAsK9h0mVsGGiTSPgxodNCsbnrbCywR5a0aO9QtDiUBCpJDffrImc4oE6Xzv7
	 22hz2ybw43b8Y//33Cuy0gSimrMml8NdmTIf+bULIGrPFx6kCqUuN8/xMyZGEyqAOoJQR
	 YJ/r/WiP7EdUAm2s1Dt/QzYbtW88WJUWUY4Olz8vbZJnTswMpygUmwBBAZEC3GbacAZGU
	 OXnCRN/y53v0yIpltoplrIGgf4HnQP64XdJKoeEFwmIfARxVVFWdkZjaJDwGJU3TPKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="b6cs/6Sl";
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3333606A6AA
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 17:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3333606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=b6cs/6Sl
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso19789135ad.0
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 09:26:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565199; x=1799169999;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=;
        b=X4/+8cZzlhqKjCoQOIqfA1NoEG2dRPTI8tFFkwjfAE0tmWw32qldVe0c0zSGBSauth
         aVgpHNATJ/R+rFUcA1pLSwQ36qtEcaYz3vLGVlZLBoZnM5E8slA7/E1g9vtZ5cJI9/N+
         bu4s4dnX4L6rmN2NyGX67tNb24CJXZtsPx+l2ed1v75b4sjvmVONOhJomkMnXbd1Q33s
         ksFI8Us0VKEvMiyDrendjk91ds6KrqpwWo4E1EHW4eOAROh3nreCYksicjg5jcR/y/qA
         5nWNhnbwl59VtFGvj9MKveHBusY6yBESTJxSY5UxGZyG6OxCKqojRghdC65fgWMf5wHh
         lg7w==
X-Forwarded-Encrypted: i=1; AL+hErFAzEFxXpd3BDQ8Yqq7c2DmYXJoZ5SliQdbpupSWO3/R4JhbsM4cnYiP9BeFxLMun+BeKo=@lists.linux.dev
X-Gm-Message-State: AB4q+uFFKWoGqpyrMD6lUuZGWusfqPGfLXTlZBBdFOInZx2cJ6VbX5Gh
	TWUUgQ8ZkUJ2SPZrt2311hczypVgNKmT19EPtkVAC7RL4geB//ukZ0enE8m9jkMQVyRsXNkulJK
	E5BWgw7U5L6h/AjYnZfOz7z54Bhpuzn4hYkut08FkJ9bsA2UUKA6hDJQwVAewH/nzn00V8vVhCC
	yPjttE1NQpByd7AdLf0YrjB7PefDK1KQh7Lhqi5fTwAVqUExcWZ6rxHztBxPTZYIVCcuDhiqhNZ
	+EdJRCQdDyL
X-Gm-Gg: AZFdTZePBrkD6Uk4de4IJvBBc4hOvht6lQ3TJY5A/uXM9o8LcTNJZPP6svwIXc/EW3r
	krro9ZKVbPRhSyuOOioSGyXtizps7Vw2clL6KMnl5gBZTPnn5O1C2ob0vSpfkc3iDt5kXCb0F1z
	FoRCucxQKFyhYHQoRkscihGfLiwaOHKYsg1jKDwx0gED6J/pA1f+q8M/5TLCQYE1APNT7UkNS1q
	Gu4tGd+9UpVSqtssQjOKKYGQ1jqOfk6adk0vwWV5OsUvmp8iYBP3jdc6TdI9YWIsAZY/ltyfDWo
	OGk4E93ipuwUuAVK74C0ZBag5Wg6ONe2R3huu3h8fq30f2uhm99CxMnX5UVv6KHLFg//uw9P7q5
	iAhcKZ579HsT+cGgZym2mf/dYhxa50heJq/WM/jidEAzpR2BNfXFaaDSQpk2vjtce4ONU0yr04V
	4yNgD7Ea5fg72agI8ZpdnPkWx5CmEZp5EaxYOcu34eLEcWKDArXq8=
X-Received: by 2002:a17:90b:568e:b0:3bb:fd09:9f30 with SMTP id 98e67ed59e1d1-3bbfd09a3ffmr12106575a91.44.1798565199263;
        Tue, 29 Dec 2026 09:26:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c7bc52b1sm22005816a91.4.2026.12.29.09.26.38
        for <mfd@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so9370605eec.1
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 09:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565197; x=1799169997; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=;
        b=b6cs/6SlfYL51ex+Pbr6hbuC0pM+2RhaJM1vX5tQBwL+7rHzPDOcmgbHKylGmUbqH7
         AvsqisTleqnMCu6kjZFALn83NTymqVaOUaxd7v/eqsKnsvvoW5naxRaOvYQazm01bDZ9
         lDF78d330f9kk5doo9Ae0T15pgtveNAkFbmXU=
X-Forwarded-Encrypted: i=1; AL+hErGuJtXS0xxi3mql1XxOLovR5qDjVx6WUKcLz9vmjoehb55zxNZf6iXbMnSc2/9+2pmDwM4=@lists.linux.dev
X-Received: by 2002:a05:693c:8848:b0:38d:1d8d:7c81 with SMTP id 5a478bee46e88-38d1d8d9352mr16378776eec.0.1798565197302;
        Tue, 29 Dec 2026 09:26:37 -0800 (PST)
X-Received: by 2002:a05:693c:8848:b0:38d:1d8d:7c81 with SMTP id 5a478bee46e88-38d1d8d9352mr16378731eec.0.1798565196511;
        Tue, 29 Dec 2026 09:26:36 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm58952470eec.8.2026.12.29.09.26.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:35 -0800 (PST)
Message-ID: <26bfa7db-c7f1-4f26-8209-c7c2f2c02d69@broadcom.com>
Date: Tue, 29 Dec 2026 09:26:30 -0800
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
Subject: Re: [PATCH 4/7] reset: bcmbca-pmb: Add BCM47622 support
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
 <20261224073316.285601-5-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-5-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> Add the PVTMON acquisition reset of the BCM47622.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

