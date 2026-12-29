Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565109;
	b=z4+xRheYMROAzu0LJ4ulSGq0dQsgxnka7nL9QAujoC1yKY8blundwgbh3pHPX85nCo2H
	 9F2uX5lL+eMn1jslnREdM6rKFZg/0YdioucAqkIaNq1mIqaRDUgru9ICwTtP00u/yT7F7
	 piKuuUF654Im0ZlMwWgeRpfmdAQ4vQpF+nf4zDXFpFdLvC7Od45/DSIDIfEF1fHzJ/zNa
	 JY2bIN25B9K8vA0elbjmIofbRRwW6JePw6vPnjYasQ0FZNX/iwBiEZhppzUlLWQZI6gFh
	 BTxSxHLLvkgshhjj2NSDmV2vk5G5+1z1SJw/Z4oBzvcbE6YmjwDtdQkuc7gWDgyl3mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565109;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=;
	b=PeG0XIaHo7AWOmRzMZglNCjHqLGo0A1kP8MSt3M5OEWW5cPb1t/sEKfDu8D/n0BXtw6T
	 yAcPlJKkRrd9qREogLdIWeD1aRsdlR9u51FEq1Xp/f9sx+AGEcHthBspIuv/eWDYXwZft
	 4tRK96GPD4tui1bPXC8LlpOKDubzXGfw0IKBVPqxwYGu6ZE1RB8fNCAZUNFHyeV2pQYmP
	 rGjwf2Llb4lpi7RV3S0SwnitpBaJU/wL0CCBzti8ZQQMchJhvc1pQYijkz4rBjO2HdLFe
	 /FPFLHpWKP+8R2KjfdzQ5KAaN5A1YQL35EVGVdCMxaNh7ijQjehDtXr4e+DlBn5liig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=a7JVm0+E;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879D9606A68A
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 17:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 879D9606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=a7JVm0+E
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso2140284a91.3
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 09:25:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565109; x=1799169909;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=;
        b=Z69wh6QkoMKy8scNHVEkMNfV/3FDcZvTdEOTvo0euFyHN+/WL0EvjbPcM5Pv7jJEv7
         JhlEkBYCAstYU07HbgeWSqKAzqzyfNkThWO9aUKfiJ6lZvQl+i2hJukXKIBKhbLHBd1N
         O00TIioInvG7NCRXgV5OlkmGB53ohtpLILAh2OP5FD9LnFa2jLB3OlrCl6SlG3vGttK1
         2rfU7spQmPOzZ5dyhIvkyWKgJgAGHi+VCjiJYz/ZpY410IGBHuDv04wMl0XHQr5forIc
         u4IZTA21k7SMA5MGJCM9pyBbhsUByuN/ptzE7pcbTsxRB86/VjhhMfAJmJadkWq5hieU
         natQ==
X-Forwarded-Encrypted: i=1; AL+hErEVz8Y4IxkEG3iTLzwcVp4PyfbnDo8XBlOMqgl3daN6oA18l3g7UBiBfhfH9oC7IAIWnCI=@lists.linux.dev
X-Gm-Message-State: AB4q+uHsnlVC8gYRv9maV+OO6CB/j3gVYHwDHXtwWaIKeyapNEyO3qrx
	KZKlCz4Xny24OLFb/EU3TOOmcGGNJMaANzW/r7pMsy2fys4Va8gYpgytdIthC5H5w6OCnXd+yk/
	GIEQwmrs+3tT8UP0pzm/zRiokY1RxMpNfs6pzkQ8q3GXoaW4N2dVfdm0SAGWngbVvej4e65s0I6
	vEzdadiXEkmmnirkiUpPNBWVFtGuyb6jtct6xsqLwEWuzGZ4+QBi+XJ8nDGy4kcnFsWvr3mmvZ0
	NHBLBaA8qfK
X-Gm-Gg: AZFdTZce0qy/YT2Qe8QgFbUewuhNfGhdN8GqtvDZsSt2xZ9uQmBxxUOlpSkTP0JicvZ
	vU0TiCQiYBGWRpUcF8Ez4UbdvkciJ8KdFIWNm6otHdw41+FZZf1JGoIw8v1Th9hqvxEgZTxoSHD
	wvrZXkzE7ANXmXNOqBI++Nk+vLwGZVzXxGmKPiPXpQj7NaxRVvW1XPNa4IO5mMjsYUXKXumVBsy
	OJB9bSloIzbBcsHu1y2TkOTbZKuMii2w8mU7LCKtTC6sy1kOSU3INlN5R0zmcjIEFX/MIg0/jLT
	8IzSBZFTqbnN83CEyagipetW1tJ7vf8CWNtQTDxoCRQr8VDqf7RX/uzJliW2zEtdwHA4opG9Hht
	5kfmrZKYXijYYipZtaxCtAWG1yAPUf8TkwhDp/8S3tPt7xMP4wD7zaO3Cm022A9wriX1zrDBr2Z
	8F8jOn8G/Yr1oJK4TMsKXRnl7+kavnIDfQR77LuhiiO6JsofO9xgrfqQ==
X-Received: by 2002:a17:90b:4490:b0:3bb:8a5a:f7df with SMTP id 98e67ed59e1d1-3bbbbbcae3fmr19476561a91.65.1798565108937;
        Tue, 29 Dec 2026 09:25:08 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bcb52d2dfasm2329276a91.1.2026.12.29.09.25.08
        for <mfd@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:25:08 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso9171467eec.0
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 09:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565107; x=1799169907; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=;
        b=a7JVm0+E/nTUSsN7XIykWqCtQ/dtY7ALRuN6SqzG7KBXDUqvXWUHolfIGMUOAKzfic
         HOgVoEdMP5WsCHjKVR7cLwtp77RYuJFcgLuVwLETgYbr+VXvLUb9GmWGcuEp3fld4+EG
         N4ScImfxjXviqBldPfcYLf6U6LRkjbFkC19rs=
X-Forwarded-Encrypted: i=1; AL+hErFRDrp13Z35/N9f804LNtsYFXd0cnVekWbNPb+QfQkyEjD2J/X6Du2GsY4p1G6PhBuDaao=@lists.linux.dev
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr33424195eec.0.1798565107094;
        Tue, 29 Dec 2026 09:25:07 -0800 (PST)
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr33424125eec.0.1798565106245;
        Tue, 29 Dec 2026 09:25:06 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm92978281c88.6.2026.12.29.09.25.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:25:05 -0800 (PST)
Message-ID: <fe714228-1686-446a-bc10-220665b1bfbe@broadcom.com>
Date: Tue, 29 Dec 2026 09:25:02 -0800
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
Subject: Re: [PATCH 2/7] mfd: bcmbca-pmb: Add BCM47622 support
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
 <20261224073316.285601-3-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-3-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 has the same PMC3 keyhole interface to the Power Management
> Bus as the BCM6846.
> 
> Move the cells to match data and add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

