Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407281;
	b=CXix6vFlawan69fI1aJ7k2+tPqrgkBZYBthoJjMXEhyprUXmO8ULO3UwKygzliK6JEGq
	 OaTN3/WW3A53Xvk/aPyWEyTxHb1wRmHHeEOsPHvlj7xAqBY7Jp9ipGYiKJ9/zOV6b5M1+
	 e9tJCFzmOj6v5u7Wk6GDEzJDnuJ0zzwx/wBFAORNewiKD7rXTQqn1/pXG/7XGItrrJt+I
	 ZUa17aLJkVZE6B+k3zesIkUbPFDLnQ3FeXIdwWoNi9VKSwrN322ecvkwvmpjuWMuIpJwt
	 L8LzsdnUX2w3O9nbfmqUoGpxcRzb4zyfZxIivMzEQ+ckXkPXdyepCWIj5fFJ19Bc4Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407281;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=HwOQuGvuSuvZ3xQX56k+3chmtQM4PHJqiS2AhbQejVA=;
	b=ekWhU1fL80kuiHGcxfPxsBt/cgcpRSc8OPSPD8Z70xQ1QMOqvlLaAzh1rSO6jkwK4tZI
	 3Wt5GQbzF/I6PckuW9tmp87Mi/mPrpewHie6S7NMn2KBIOlFP9l0/+kyNWzrnuYEDl9/i
	 pgqbHR5fjvS+HXsDYL1LppR1D6LKfscX1sgPo3wJ5lW17fkWemQIIxX3J2Qri9HrTahmR
	 rVqYjTBePc3FAAT5RKbDMT9hzw7reP2GceRj81M5S0MdFuaRH4GbIwmfsQTvmW8ND9foB
	 wYH1y/gwgLWXmK42q0viBYkUIazMHJI+f2l70DgliB+ZHDgifWHz5h4XTY8Bdke9UPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="R/frFuH8";
	arc=none smtp.remote-ip=74.125.224.99
Received: from mail-yx1-f99.google.com (mail-yx1-f99.google.com [74.125.224.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D47E606A6A8
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 18:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D47E606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=R/frFuH8
Received: by mail-yx1-f99.google.com with SMTP id 956f58d0204a3-677d35fd1d2so1275110d50.1
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 10:01:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407280; x=1797012080;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HwOQuGvuSuvZ3xQX56k+3chmtQM4PHJqiS2AhbQejVA=;
        b=w6FOUkIA9H8HdbjO8EsITWW1z5gTDUAGJyHARh69oDYXzI6cNQHRBtAuvtthCQ4BQQ
         L0A2Tqj5q98QXKXhoPxQAKp/Myb+S43hO6xrXbiQJXwHPjEJlgkFmwcyqKno+8lgpawg
         bgq1hNxx071rP1NVuE+8CDCVlL08bZLbPz6JBOafavX8biSf3f9YiqLjZEk5AgBFGjfx
         C0k9qFYW+lpYTcvvyl1NAtt5K6VZvPXzgko7aK/Z/sAbxrEM7YOBmELBpXfbAMzpJyt2
         psswcxGziwwSfwZIKQ5NELwtxAqQpSvDeaZOulIcwIUry0rzfQ0UVQD6XC/8jEN50ERT
         d85w==
X-Forwarded-Encrypted: i=1; AL+hErG5yo0Bnb8dEIwb3KlDcholniIrX9r2q9XOkU+DPegBnRth92ip7hh7a+OPaShtrvCJK7A=@lists.linux.dev
X-Gm-Message-State: AB4q+uEKZzbE0TV/Cu0CEAfahQIOGMnPijQ7TY4qBKssg7E0SVlUz4Ay
	kS07C+2mAW1cAJqntvNUdrUyX3tAvNr4HlUIxHF4dizGtaI5co/foBfvi1o5XRB1nCaBxAx2gGp
	7oaZ2LloW4jIh1zYFr4auAsIGTQWSMeAcdyXx2YhSg99TtwwyGqN72tY8ZXYq5f6WxGOA0SOZex
	aFmnGiQxg0K4JIAIsAfyKAVp+G+9QvEmKN/liSXnG5J3hjADennqZs2jjhXkdR8ryP3YgjfpDGd
	9DBSMu5yeUX
X-Gm-Gg: AZFdTZdc/Z/eqPJoerB+T8PkisikT6k08uicboNid7Bzn/MYrflNB88yQqs+UN+ctOt
	kFt+6hWZvFLA7fAfczgNUaQxPT7JP6srAEUEpE2jU9Bcvd+HQgHwNGXjMRJRnzvryBjGpEtaVzX
	50iIjX5XvryXvlLgBveGezBsKLViSs7jn0TLzATjQyhuMYn2ZXfOlmvDcK26KP0vtVJQoXh6Esb
	WktoZKyhQD9OrX+XbY+axSW2v+kG7Ch7iGaN+FSSQLaTcRH4Nb7g1qHKYUJTi1IQgPgqMWOYGOQ
	GaVLS+a2YzHGEAYnQTNP2XNQtfx4dlZZLGfP2YLqzF5TyAyM+CclodV52Df3yPjnEz0bGi5Fy/O
	B0EExvFSWvYpEIBO7O99WLrNGQEZKVPg2fdX1Y+enV792p8kg+Ak1zga4XHjKWU6HPubDdy0SeK
	sJo4WL4lt2/ZcY3Pdteb43xHk/4tEFd8XgrI2Jp9ew
X-Received: by 2002:a05:690e:4088:b0:67d:b4ba:b4c5 with SMTP id 956f58d0204a3-67f6ec7b3c5mr1212160d50.31.1796407280094;
        Fri, 04 Dec 2026 10:01:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-67f0cd55be1sm29836d50.48.2026.12.04.10.01.19
        for <mfd@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 10:01:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f20addba1so185936685a.1
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 10:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796407279; x=1797012079; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HwOQuGvuSuvZ3xQX56k+3chmtQM4PHJqiS2AhbQejVA=;
        b=R/frFuH8OfPMkkw0Xb4Civ0t+n2Nw4IvMwbV60fP7ZrBW8Uw1BiqIM77++TYZiX3DY
         J3SdwA/1FcQO+/28L+QQpZQQoBDoHBZEFIiJqLLm5on0BCd+msh8NMb7XIrI7u/FDB4K
         Tm4KMN9Ry/aHJrwL53R78Nl5qm9KocrXPQj+M=
X-Forwarded-Encrypted: i=1; AL+hErELDQcjHiGiejvIX7fIf7ZaA4HYKlmuhbL+unQaY/P/XduChQo2d0Y/mJ0gbzoSBFUWkDg=@lists.linux.dev
X-Received: by 2002:a05:620a:4010:b0:949:7bf4:3b47 with SMTP id af79cd13be357-94a82790e7cmr488854485a.27.1796407279147;
        Fri, 04 Dec 2026 10:01:19 -0800 (PST)
X-Received: by 2002:a05:620a:4010:b0:949:7bf4:3b47 with SMTP id af79cd13be357-94a82790e7cmr488845285a.27.1796407278477;
        Fri, 04 Dec 2026 10:01:18 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47cd33sm285976385a.11.2026.12.04.10.01.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 10:01:17 -0800 (PST)
Message-ID: <aadc4ebe-04e3-40d5-89c1-7ff9a948c036@broadcom.com>
Date: Fri, 4 Dec 2026 10:01:14 -0800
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
Subject: Re: [RFC PATCH 6/6] ARM: dts: broadcom: Add ASUS RT-AX56U
To: Wadim Mueller <wafgo01@gmail.com>, linux-arm-kernel@lists.infradead.org,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>,
 Russell King <linux@armlinux.org.uk>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261204151052.393800-1-wafgo01@gmail.com>
 <20261204151052.393800-7-wafgo01@gmail.com>
Content-Language: en-US, fr-FR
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
In-Reply-To: <20261204151052.393800-7-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/4/26 07:10, Wadim Mueller wrote:
> BCM6755, 512 MiB RAM, 256 MiB NAND, CFE bootloader.
> 
> Working: serial, 4 CPUs, watchdog, reboot, NAND (read-only, stock
> layout) and the WAN port.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---

[snip]

> +/* WAN, internal GPHY */
> +&sysport0 {
> +	phy-handle = <&wan_phy>;
> +	phy-mode = "internal";
> +	local-mac-address = [7c 10 c9 e2 3a b0];

You will need to figure out a scheme to assign the proper MAC address. 
Can you use a NVMEM provider like what BCM5301X does?

> +	status = "okay";
> +};
> +
> +&nand_controller {
> +	brcm,wp-not-connected;
> +	status = "okay";
> +};
> +
> +&nandcs {
> +	brcm,nand-ecc-use-strap;
> +
> +	/* stock layout */
> +	partitions {
> +		compatible = "fixed-partitions";

At some point we will want a dynamically parsed partition list, does 
bcm63xx_part not work here?

-- 
Florian
