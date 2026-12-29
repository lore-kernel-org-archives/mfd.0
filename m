Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565090;
	b=RitWcfBTYnFHRc/1iFMsBJkqzX2JwKuAS8zXJ2BeewxJJGlBdPKI+A3kVsIiChchiVOf
	 ZvnB48ZJGGhPZkqQ4db8jDJqNLceRgsrz3MvyDvwiRbJ5JTKhYyu+YJRNtesThwj1jY3o
	 IgQzqdMtvhaaSbF+GrVs1aXKFeiJG+6gxCsUJ36aRA5X1Pm+7MmfsHqiAwh4FXxdERS9l
	 PoOLJCqwjdSjZmlhLjde8ibxU69LjzDk2sD6Ex3g5dl2In31VdwDG5bpQeilPvJvWMCEa
	 L+t73yBnUqi3J5fsb80y7VXH6UldNQW2R0lCx+UB81gnJBx3ACVi77Yks+6Mgs/VzbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565090;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=;
	b=k36GvsHmrQJUS8/DriQH5XNn+v9nvUkZ95rBvrMq7RsnP2GPy/ci1DuIy7vjmbDmFtAc
	 zOqK5XGRI2D6ViMuov7znhOx09cjOA3bxQ4blI80G2xY5Cd2rHHgsR2vYuo2AmJG4NLmj
	 uJCYMipW9TXfn3BAlHt85KXIv6v/ULHAvNXTQ7zRVnzEcX55zyJiC9WJiLtlfHQjcWjSj
	 5yJzyNtttHQMrcgoUHGtSr862gIcbPu8ZpbKDQNmQeVnsqf72d6/RT5Gla1+XQ0Parcz9
	 P7Rzp9XVDXaH/RfydgR8pWdhCrmN+JTn2qnmA89eSI0jjLmuceEXnn0PGx382U5ofLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=RtcTFUD4;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A7A606A683
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 17:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13A7A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=RtcTFUD4
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso2306791a91.1
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 09:24:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565088; x=1799169888;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=;
        b=YvZjS1SBd02UqPcxo7eVb0uSmOXdAtawR3zCoQm6Mqr0V7O75fLPNSWfJXolavRP+1
         Uqpz2WsXvtiWlIFIUAh9vMO6w/ssCi3Z0qc3JNJfajlgajZ8M6GsucBNfWltm9hHOh58
         NsrEXX14qp4U3YQgP2eoTi13fRtEAKRbMnqRWcRYKDzRMrv6nhWAPAZgcXZ2yUY62FkW
         UUD+88Re5seK7X5JLfGNWepplYkcI9GsYjfv1jIbyF6blppr/rc/NkoSC9Z6oDUS7gcX
         /qfvHUo6eMp/mp2wgcsgKF/q+lBQrUHP2vUbM6WgEocqR1bn6q9EnykTQG9+HQWbPn0/
         MdHg==
X-Forwarded-Encrypted: i=1; AL+hErHA2lrrbcBvNBbIpc5K7AA1/5CkxeDx/wNoKl4fjRLN7696tZUPnvCYkJQRsERDjNPhDkk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGDYln6Vrscy+Fb1H3OYybk4miaSITMV9gTar/e+txUmTgO9PiC
	YA+KawZj6YgW7W++jmk54fxtzhrrPeUH22/S3HOw5WE5CHtEIQ9gmzCtl0EQM99nVpIea6VKait
	0FkMkzaouRa7OENuwEbvPErbte8ZS1hHPWIqIZxoMxwAuqSbe2R5HmVjae5+ShE13m/GMVYR+47
	LKwEqsH/pQT4fqgHSO5vgjl2tT9qPLStmC5jU6y0Q5hn+eJCVsCQqKfYyPravBC6fKNgg+OfPNv
	Zt+4loJgL2L
X-Gm-Gg: AZFdTZccCS1eu35bUjYhPWFTO4Ve2Mb574nPOdVGefO6L0X7V6lRWCzIcAKIy3QWTSu
	URDIa//YEk+l6RHpHksMa6d7NTr5feHLfksQSpwCQBNWO7SGstnECWdEZQt7j82gtrdv5xDQo/u
	tt2W4E0Cc4BykujoZzCoZf9WNMif5lA9y7D+64H3lq9bN0E/81WX1F0C0sJPUN/D1gxZD2x+09l
	0DKQWOCOKOtm4rCztgN+zCXBMplx4LB6DEe1JP2OaQVLNQ5SExcB9VzINdwPKxpFa3MyDEHR7Gj
	BRPynTJECJ+2czhPey9hGosbMkLyU1tq/WKYh3Tr1iBRWx3FOfhq9y962ZZ++s4uMgAf5tBIHzi
	VDq1X28sD9dLmbGNGLi8ZfkItSDXsihNKA2RA2vBHc3xrmAuk8Qtrqu7oypYEKhcRcEyFUMca6i
	xSlL6d9tj/LKhN/gkNs/k6eTCk9YMuUjImViZynTRUDxzCpd50+wA=
X-Received: by 2002:a17:90b:3b46:b0:3b4:f648:c41a with SMTP id 98e67ed59e1d1-3bbbb7e3741mr18682567a91.46.1798565088353;
        Tue, 29 Dec 2026 09:24:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c6c8b43fsm10770732a91.0.2026.12.29.09.24.47
        for <mfd@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:24:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso9327075eec.0
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 09:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565087; x=1799169887; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=;
        b=RtcTFUD4F0rwKP0tMN732SYYxjarkb/o+tLCz7E02/oP9SJV2NXYDxhR/hG+1ev5Zw
         XxJodIVNEL09tKilU7X+5GzJDXIMtAsahs5EurR21Li9Ecj77Kp6p10GPIjg4RGW077Q
         QgRZwhafRrXaIurUKI9GgEL+vuuqw9lBhQpTE=
X-Forwarded-Encrypted: i=1; AL+hErEz9h/OznwYy8weSae7Jl79xvDz/tzaT+vq4naJ7nSHRLgRuX8dpyroaeZFy8ocKUUY6fs=@lists.linux.dev
X-Received: by 2002:a05:701a:8157:10b0:1b5:b04:139 with SMTP id a92af1059eb24-1c9ac57aa6dmr22032242c88.0.1798565086714;
        Tue, 29 Dec 2026 09:24:46 -0800 (PST)
X-Received: by 2002:a05:701a:8157:10b0:1b5:b04:139 with SMTP id a92af1059eb24-1c9ac57aa6dmr22032191c88.0.1798565085872;
        Tue, 29 Dec 2026 09:24:45 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm92976535c88.6.2026.12.29.09.24.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:24:45 -0800 (PST)
Message-ID: <41ded3d1-9f1c-478b-ae10-821ce2d11b01@broadcom.com>
Date: Tue, 29 Dec 2026 09:24:41 -0800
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
Subject: Re: [PATCH 1/7] dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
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
 <20261224073316.285601-2-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-2-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 has the same PMC3 Power Management Bus as the BCM6846.
> 
> Add its compatibles, and BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

