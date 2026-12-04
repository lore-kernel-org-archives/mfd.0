Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406337;
	b=r8d+IzeiHdhrbpaxr4sxmYhfAt1YnsAJ2RZbmkE4czaVt6ZddoaoGBYndLLdiU+4Dptm
	 nGHQGA0KwkQKxXA97r/XuRjrHteblOA8vDJROhkqJgOm/VaZw2kRHaBEHNfAUEnLKGqiW
	 h3vyGzqs+YttW744cnBBe6gi1PV122d8OgcS1bdmx7NgULu80eQofcKS++1kj6w63i7Zn
	 0iAMLL31S711XLCe1qV2iXgCYnnTMWfkJ55y9czYQ8jY955jONaKizaVgHUJXstfNh8zZ
	 Cmt0FW48JsXZclA06XnoxuuXZY9rOOffzmGeICV/aZlXoL3NRoLmWfNrhfTvfsXYlNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406337;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=5WO6/eeNueinQLQcFMiCWGeV47ZwVVTjRd6phaKPPlQ=;
	b=B3w/pdqPHRXUrfWh4TB6tOaTkxx0XNMd/BQ+7uI8xlIELlSq3FnXzsMLsUCFUB03tNMA
	 sWkhxULjTCRZ9R/8Z1aBvRHZgxaIch49C+ppRwzg3prYqgvkAYuQRN7F+mAhaG0+TmKxS
	 iMc/wodf0TdJlIpMkbMhlFF8Ml+UngLAB9VfVhYz6vsIrvur3zoon4RIKcVYMFz9+Taqk
	 kkd/leuEJM+yN7gLVLFxz9Xp6cX6ezkKrLsDyQjEPvbVZ1S0WrYdcI9MPdFNRVLxZWjfJ
	 xcC8Bi8iDK/jsOrGQ35VO8OsWQH+/9uEuWEhrSyjlIGXVsucocFFaUqRU/MjtIbNdZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fyE3eK9M;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DCD606A322
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 17:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03DCD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fyE3eK9M
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so802773a91.2
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 09:45:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406336; x=1797011136;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5WO6/eeNueinQLQcFMiCWGeV47ZwVVTjRd6phaKPPlQ=;
        b=lRa7qHAO+Zo6GqAunsNupIzAZR0t0m4a07XwQQYACdRkg49a9aeD0YDHXvSBpOfWrd
         ss6mXcTII51eI1W2IUPV5fauoKAmB8SPi/v15KlMOS96jLYn8k5fEAMVi00jTQPVH/Vy
         R7tzu0YomX/11P9wcqX0m6e8naYw1cih0UTc9VnGjq2cumJqoOKDfRuOkutd2+FQh82Z
         6eEfOyemQzfi5ozLE/MtrTeSIKYPOPuxgN3Iy4X/bzk9EokZP8MglFQZNBeb8jc92jb5
         mBoWxWZZ6rKPeVgEjHE/q55y7Z8bwKLfNnHSLw7rDH3Ej7hbyHKJOTlGD0hFxy4degEv
         Re7Q==
X-Forwarded-Encrypted: i=1; AL+hErGSQs/N5zuIWUhiyGN8tR2oqO8QMkbp4UVB2KziHyrX9lYgmgEjeiCng4ToepUF4KrQ3RQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uECJCnUv6BUkNOU4YubctnWcJNtehvUDXFrmqL51Qm3iMI0D8M/
	8Nqidy1NNLN1TWastmterLHHHRLzN+wxTaei1PCwpq/lHbd8bVds968ssT/TsB1RJv1kcG9dJGk
	q3S8dmz6Lqj9wVKBevgcG6zNvZqp1R5r5GhLhiHAQSXhPnmBdgqqUcG2rzmoCRT1f1CJoPdb8Gs
	iTOSu4rGJeZB1S6KY6fqywNVscDkCWsdJpmDRCKxw76HqUyPQgh8dc1gXBxgLhjOTt/ACm9/nUt
	2gjvU4jMssl
X-Gm-Gg: AZFdTZd/fqLNnOJwWNITm6b/bdHBJZ+CLKmBhF1O1T+Pedgqw0y7te6c9AxaMs8crMi
	3SuoSyykW3kalW2kaQHp/V1sgmd4JMAC/YqgULdLeAAEaq8OOzFvKbqsS0k9Ez8DJohBMMNKWwP
	BcIY1xaLTNMCcxtXXQCZBxOiYIDOOJsCwjA4McpA/ssXJkjyL8f7vR/A99q6Tug1+UpL1P9thX/
	3gdHp0gAc8iq9adM15P9E/8T/rcU6v2G/ccPU8zQoFcH3GqVEOvO3AolQw9pmFwg6ohyJeUi4Mz
	Z7ID/B6zz0seQ2dNAGocTUcS3sPq5yLri4RvtNbTs72xUqbgCQ0Je1NtGpwTxt6b1Fxb7oIwJbT
	g1VcauJddmZFtujKptMxtPrKZL3tydSKIP7R11BC++8Pg/dyLfX78bGi5KsN45+viZa064ci9L9
	nSi6+WU6scHNQVb3mB2Yuff4XGFHlTqp2NoyKf5j1JEkM=
X-Received: by 2002:a17:90b:4b86:b0:3ac:96a3:77d5 with SMTP id 98e67ed59e1d1-3b5e06392f9mr2131461a91.36.1796406335885;
        Fri, 04 Dec 2026 09:45:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7aa4d11sm4144159a91.4.2026.12.04.09.45.35
        for <mfd@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 09:45:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cddf142187aso727378a12.2
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 09:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796406334; x=1797011134; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WO6/eeNueinQLQcFMiCWGeV47ZwVVTjRd6phaKPPlQ=;
        b=fyE3eK9MCrz72LxYeXen/bPjBw+1reSVI1a2vVw/9cAZCG6ay80ZhKftcQkzbIwRBi
         2+jh+px4vY4gKyno0Tvq+QvismLOpLPItE1YmKxzDkZ+qZtfNP6NpwXuvXiTECIm1nLo
         OVlWYXXT/X2SVKKc9ASUpZ/uey7AWw3zLxHN8=
X-Forwarded-Encrypted: i=1; AL+hErHkV5QxxeJ+rO6CwyGoPcn+qW6hdYcCW02cE4WeMYepKhiJ8SV9xAN8V5i7GRRZK34RKEo=@lists.linux.dev
X-Received: by 2002:a17:90b:5484:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b5e064db0emr2349402a91.53.1796406334041;
        Fri, 04 Dec 2026 09:45:34 -0800 (PST)
X-Received: by 2002:a17:90b:5484:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b5e064db0emr2349369a91.53.1796406333611;
        Fri, 04 Dec 2026 09:45:33 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm5026983a91.16.2026.12.04.09.45.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 09:45:32 -0800 (PST)
Message-ID: <66f2bae3-721a-415e-a8d7-8f7e2730efa5@broadcom.com>
Date: Fri, 4 Dec 2026 09:45:30 -0800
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
Subject: Re: [RFC PATCH 4/6] ARM: dts: broadcom: bcm47622: Add TWD, reboot,
 MDIO and SYSTEMPORT0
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
 <20261204151052.393800-5-wafgo01@gmail.com>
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
In-Reply-To: <20261204151052.393800-5-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/4/26 07:10, Wadim Mueller wrote:
> Add timer/watchdog block, reboot via its soft reset bit, the MDIO
> controller and the first SYSTEMPORT (WAN).
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>   arch/arm/boot/dts/broadcom/bcm47622.dtsi | 37 ++++++++++++++++++++++++
>   1 file changed, 37 insertions(+)
> 
> diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
> index 485863f9c..e1d20799b 100644
> --- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
> +++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
> @@ -152,6 +152,19 @@ nandcs: nand@0 {
>   			};
>   		};
>   
> +		twd: timer-mfd@400 {
> +			compatible = "brcm,bcm47622-twd", "simple-mfd", "syscon";
> +			reg = <0x400 0x100>;
> +			ranges = <0x0 0x400 0x100>;
> +			#address-cells = <1>;
> +			#size-cells = <1>;
> +
> +			watchdog@80 {
> +				compatible = "brcm,bcm6345-wdt";
> +				reg = <0x80 0xc>;
> +			};
> +		};
> +
>   		uart0: serial@12000 {
>   			compatible = "arm,pl011", "arm,primecell";
>   			reg = <0x12000 0x1000>;
> @@ -161,4 +174,28 @@ uart0: serial@12000 {
>   			status = "disabled";
>   		};
>   	};
> +
> +	reboot {
> +		compatible = "syscon-reboot";
> +		regmap = <&twd>;
> +		offset = <0x8c>;
> +		mask = <0x1>;
> +	};
> +
> +	sysport0: ethernet@80400000 {
> +		compatible = "brcm,bcm47622-systemport";
> +		reg = <0x80400000 0x10000>;
> +		interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
> +			     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
> +		interrupt-names = "rx", "tx";
> +		status = "disabled";
> +	};

This is dependent upon the bcm47622 systemport variant being accepted, 
you can omit that for now and add it later when the binding is accepted.
-- 
Florian
