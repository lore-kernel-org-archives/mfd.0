Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565227;
	b=r8Y22oOnDBArpE9HpWYsaWbX7rsNKA3Pqwg/zJ0NPRjUZeb4T6FZ5U6ZaP9Ngg1dzwCv
	 X/rmoLxFR0nJ8cdMKJsaUkmtRUB5+mZEIBXEXwupihXCECuieLeeZ6bYazzZ7dMb/p11M
	 16PwM+5gcS2tYH9TcIyyv3stApkmN+33gpsji3F/k/IwC/nhnaLG+vJYXKkXEoT2u3doQ
	 QTxE8JzCjRSaGEOXqmb5EqHHUjpgSUpD/VHq6uwuE3g7THAcvzrtPsHlW1sCuceS8HMb3
	 reribPaWgAAvw94w0wui6o/Om2E4gybbqy+HtuJQ3me8rBFTk3OIUHWRFDC4cboEdYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565227;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=V/AIaXVMQ2nu6Kg/Ad63SVdCA6Wmfp+giXallkokvqA=;
	b=c3I6yLXSZOjX5dY/Aaf1hUa9B1JgyAfcmDbSh/ptrIFd7c95NMoZc41I9L7oTVVZgPLZ
	 gMWhKnguRs2kxeYRLyMKoLvaiTNGYTGv0s7pk/eAMGHsUyUEkY6HTku17gQUxlD42B+S5
	 d3EJTXDCdZJdpb6/5bYdMaWT9nrZatpM+4YoDuVk0jqUBK6n7H2+Hcjd8n5HWxTEC454j
	 6EN9trE5n1ypuxr7D9/UPwP5aNM5v9MW4kxxMWvMDqvcuoWtHzt57Oaz5WQ9A0EtS4tsN
	 LQnpWttS41oJJbp7syg5VqGG/cNgWMp+UCqV1MXXdJXliVO3m0Pj2lN54ME3FeKADAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BxGX5jwa;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64841606A69B
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 17:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64841606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BxGX5jwa
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso2307557a91.1
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 09:27:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565224; x=1799170024;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=V/AIaXVMQ2nu6Kg/Ad63SVdCA6Wmfp+giXallkokvqA=;
        b=tpxv2hD27LjpM0RFROrtCDpREYX1JMwlClo36mZ/A5+jSsZreZhHkxLEjuTmnV3UNb
         xyyLUH5WXEYhle1Fj5U+IXvH0qrKVdYReYxNztiTdjKLl71rjcsVZXoxDvCQLKv9vMRC
         0++Tusp42/KXCgzudrHc3UYAKPk5acvd3ybcdl2h6t26owbh+A0rXb53c8Aq97VqT3Bv
         aFwLBrFbOE2YTLrYv4IJjP4GqctgXueuVPvc7rhbZV8Os4+SrTiKW618mGEpHiZxmSSj
         XgAnECW/XKgBzhUSO7gIJ3folBBiXB8MHp5T1HPkMbtiVVy4nKwZK+w6vFdr5iXAP3x+
         R+aA==
X-Forwarded-Encrypted: i=1; AL+hErGjcNaRpc5YVt3p4ewJ+iYcfwfD8CEZa4T+s4YJlrG+fYwW41JqrNhJArIhq2cMxJa+OII=@lists.linux.dev
X-Gm-Message-State: AB4q+uEmmlr+KYj1Q61OYlTma3DGUEQy52wudlfQ6zM+HE5HsVBQupK0
	1Ns67VcCVXvgwTbEOTesWg5lVr8PVf9+34ylBlSVGLPIdITStY1mevSRLusDu/aCDV1pEPIgnFB
	+CK+XUWxULH7aYheMkJ8JyXaUR7wwOvp11200kW744IxIEmUE4MVSboWEiWEUyEhTIU1OVRtYG4
	f/EKAt598uGWbGwuhNEmx125RGn9es272nj2WTtT/qcoBDT/qeG4gLGe1ZYnPtJYUUhqVlnp1KA
	kTvbp9IIR3N
X-Gm-Gg: AZFdTZdA23VZ20ozwHZSjCjmREno7RbZlAO/rrMKxrs0E2ae4kjU71btMp90SGMeo8i
	T7iSzxpG9eFY5ioZp8+SQyZcHBBqGfT/hWJRhns+xGfwANGgYUFwYai49Pbo9g8qiziVB1xpqiY
	XaESPRhEVGpvhM1gs5QIxD9VMgimzrSn3zkMBGERHh1/zJoYHbG3EHXm3SOp4wj8jRbno0GjdOA
	7Wl73HXezA7CWt2I58JAeb77VWq7ZQizZhTIBb5QVxy0QFg73BrMRiMDMDyrsPhmNr04AGy7Jsl
	/vIiTfL2PPkOIV5+D9d3uST+hi3K9IYxT7AjAuSk6Iaec994pQM2y6PV1lZ61kT+freyJ2WYJje
	NyTEJuNH43Hg5hsIOayBiXTp8rpjni4CdPGYq8rDpU9EXW+qHtR7cdhto1cmT9lOCk/r7+ogWCz
	kq+JqNZPFsdVKEr7CcpBFPaOm+K19WbnNRdbXwhNFy/huC/cqvNIo=
X-Received: by 2002:a17:90b:3d8e:b0:3bc:d970:fb54 with SMTP id 98e67ed59e1d1-3bcd970fdedmr846519a91.10.1798565223586;
        Tue, 29 Dec 2026 09:27:03 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbe7c506b3sm14208079a91.7.2026.12.29.09.27.02
        for <mfd@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:03 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso9329672eec.0
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 09:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565221; x=1799170021; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/AIaXVMQ2nu6Kg/Ad63SVdCA6Wmfp+giXallkokvqA=;
        b=BxGX5jwaf9peyZrC44tJZcv0AVrkYv9Dt7gR0rkHkau1dmHNsFS0Sq3lNP1d6lkSzy
         BVcQeqD7K007wlI81Z7wjehRs7ZdRVM7Xv/3aTaccdGV0LqP5AISOC8L1IqvkRyD3gue
         4xLU9DN1q3svcGpTQnWwHYJqfTOiVP1cYp7/8=
X-Forwarded-Encrypted: i=1; AL+hErGybFdU8c/hbOM/KI1Le0wveDFktRbcgj3erqrB94QXr/Z7K1Ggbl/CsUuJM+SHQW2RmrE=@lists.linux.dev
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id 5a478bee46e88-38b27896b1dmr37965916eec.8.1798565221242;
        Tue, 29 Dec 2026 09:27:01 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id 5a478bee46e88-38b27896b1dmr37965856eec.8.1798565220553;
        Tue, 29 Dec 2026 09:27:00 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm89665563c88.3.2026.12.29.09.26.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:59 -0800 (PST)
Message-ID: <6a398b0d-58ba-40af-ac43-e1a46348ccac@broadcom.com>
Date: Tue, 29 Dec 2026 09:26:55 -0800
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
Subject: Re: [PATCH 5/7] clk: bcm: bcmbca-pmb: Add BCM47622 support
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
 <20261224073316.285601-6-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-6-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> Move the clock table to match data and add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

