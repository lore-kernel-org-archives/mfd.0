Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565332;
	b=vwGrNGoM7F65mA4Kawc7nCmT9IXAGCpDMRcvhnWuBcN70vzroDt83vGyb50jRimLY2II
	 M3a5gZEsdS/42iUgnT0hpVhWjILw1tOZEZXQUya4DpHbffVShxS5BUQnO3bYewpi3NGgt
	 pDMW6GWlv5dOkS6XpKXsJ+EyN5wXmxVwBQiEeAbclcr6z/0QH+9VW67dgJKGF8LRjvJDg
	 e3p/XtUeaUKKwZD5jW5O/OWDlIhUH3gIA36KYOHVx5CQ8qxD+cWLqDHdESDKrdfofMt2J
	 QdT9D5bYzA3KnwHhU3X7fB7BENvTEzjVv5XdmefGq0qouu9hxeO5PC9kdjw/rpm6e4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565332;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
	b=fLSntnke1lZcA9Kx9Y1OmSwA5giiBicnpfnldCuMhAKhWXE3d3o0/eGmbPrNPaEmHV3W
	 YQjkwEeXb4BCyPiPTYmK4a0TIl0pwzFzHIoUiK5sk3P1/RoZhNUAAyr8XruLL02mqIjt0
	 sOGEO9awh1h4Aq5qCgNqBtiz5zGnkVucwfSoTzzv+6dfObAJ5vKCNIpp96djfH6kOFuRL
	 Ejm4TMm1wrvUqJDM3TN9z/M5m87jX0iRn0FH/vqJSkU2UrXydp8L70PpoBlxBVKDhCVDy
	 eoLBsiVol8u+kfY0hHovcAZQ60PEGLRxwQzgN1ftOUhVlWVPkVWvjkD2NfFwfk87IGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PKPeNJNi;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762F8606A684
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 17:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 762F8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PKPeNJNi
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso2965771a91.2
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 09:28:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565332; x=1799170132;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
        b=NFZyGepY8G74qo1wcbZ/70N1aD5z3PBBMBs5KtkrL9CnKBelpb4tHxBYRkLfoQmxpI
         Tccsafl9Nw5KqVcAz2petPzGPqYOO1f5lSYze4avf3K9Qq8pJNeTpA97M23XSsEyK1er
         h+W1wDL7IBIaSaST2zUBR2ZhW6c/2sKAaOxFnWB1xH+XbcMd8FpcK/yY2utVYMtDXTzl
         7AKoitTzIhtk+6Z3aFnXvQJpYVbEQBKC9zTyO68duBVgpi364ObFNarlJOOj2Sq+4Rb4
         wm9U2hpqTnEIoLU+cDLBAI2KbKGiv8OwDM+4Ki9otTxXwQVUuDMIVHIcGavslsmJPqll
         Aq+g==
X-Forwarded-Encrypted: i=1; AL+hErEudXFXAjQSu+agMNKAAaY78mlMIf7kMdRFIMn5IB+ozW7xDlQbMoha1SauKdxAA0a782g=@lists.linux.dev
X-Gm-Message-State: AB4q+uGJ1eWMbleS/DXWq32DRb6lBbAaeWvXZBqrGMRQQGqzy7dBMg4h
	y1iYWBmNdySitj62k03kvdfpRhe3+nm7ZMKpe16iJ3Z1qtW3odOGqrqMDJE6cExtof8VTS0XiqS
	RONkdgtArky1slLaZEKaOMnNAo5DjYJbdNrvqPThDbTN/62X3fQ/mKzyINEGQ8GAemH2wDQ9ZPI
	b65Wu2BSX9rpVHqIRhML43Q6Q/I2D7GDnlXvkt4GBVcZL771JD/QovhpzaFMg2Mr9HGu8zBGpY/
	XC04bCRGWYJ
X-Gm-Gg: AZFdTZehPokDqXZ44lhXJhKsgFqNLHzK8tXyJ0yg/Bo33jt2ZKPPCXG3BTCUNrLw6+t
	xz68SEeILO8mOZk7KRSNkrMzRmOBl4Gp68oGyVeYWWDh5761YwbsJq1fIkJtLqoUMYg0zG8gLVC
	R6TJ3UPJenJ5FSriuBuNanRDoRBNipfhX1rMMlpJnT2r9vDlPXoDM0wlS/dUWwmsmeTG3giapdl
	RMSfRpWoCtHmgkRjIvjuXmh3l/NuMLMTtB6Z+lffVesQ29pjf6LpQ9IE7MJixM6oDiV3LYY2XXw
	oFkpYKBJWuYfhb4Y8GZlTEz/vlHdRIV2Nkr2SBLiGHmTjj7B0Wvs0EaPi5TWkOKr/Jzv38B2coU
	CRFzOS25AfO2gC6zdfj8f08nWaJs3Q8Vppg6ivQFFL9nm5UoqYwphOWArkFv+Ofumz6F1es80VX
	U5eafMdeulz2f8B55vitWLYZxxwTS7x4+6Oy01FefIYasiE2t/
X-Received: by 2002:a17:90b:2812:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3bbbadf383fmr17711416a91.0.1798565331874;
        Tue, 29 Dec 2026 09:28:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc91864d4asm2756138a91.4.2026.12.29.09.28.51
        for <mfd@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:28:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a9d455ee4so495238eec.0
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 09:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565330; x=1799170130; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
        b=PKPeNJNi61FA8OxYGh7WfOgHV8xPycSD45qQ4/swtG8vXawhwe7c6Sxta2jsFGSH/g
         65KgJUvfaNulKx2tmBST5MdM62U7dFI/XMAI/5u1VXojq3LyjAU7Sd7ViADmXnOfj0Q/
         KkUqM1NZA076IKNJBvGX4UEVHdEYrVyUdq/Bc=
X-Forwarded-Encrypted: i=1; AL+hErFadTkUQn6qvglnqdTo/yNbzJC5AwdrSSxfVotCQksj3Zf73SbI4J/oimHfOF/zo3z9Jsc=@lists.linux.dev
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr36533783eec.10.1798565330039;
        Tue, 29 Dec 2026 09:28:50 -0800 (PST)
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr36533717eec.10.1798565329192;
        Tue, 29 Dec 2026 09:28:49 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm79046831eec.15.2026.12.29.09.28.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:28:48 -0800 (PST)
Message-ID: <852ba3c3-29cd-42d9-a321-bfca47e19426@broadcom.com>
Date: Tue, 29 Dec 2026 09:28:45 -0800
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
Subject: Re: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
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
 <20261224073316.285601-8-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-8-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 has a PMC3 complex with the Power Management Bus.
> 
> Add it with its own specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

OK, this one will have to go through the same tree as the binding, I 
could take patches #1 and #7, or provide a tag for this one, which ever 
way works best.

Acked-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

