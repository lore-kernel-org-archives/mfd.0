Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565180;
	b=1KHhceB0NOHrKlHAkhGCvWQFnt40w0xGprHrgMfPVp3nwZurbDcIAmsG7BHZShfmNVgx
	 0+l1ugPkNEqDMSNf06HgOIVz+l9jYvuuve/TIuXofSq3+vtZYZmkZY1aDCaqK/T4hei84
	 vpKoOZar4zqKWTm41odoK0nLUvkm5uaM/BUJwpykIfZ/J03IppQO914qMcKlP9BpJfGS8
	 FS6bwcnX8rc2kaIyX8sT0lZkXvB6bKtPZTr/iEibC4hEA/i5i+0T66BJ2Sgn4n201LMRx
	 bpDBLwE5+U7k21e8c5ad2kunKxrjcD7HlxIsUPcTXLkMWfj2mPFDlnHQSylTxuzgNoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565180;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=GG5ZVs781ga5NbSFgPAvP1B7296CmRbvDsnmn9w0nx0=;
	b=LBR+ps4c9mgSGe7hS5oc6pEl5SqjJj+mBBGcQxDcj7heJm3SOUkvZRX6hcxzxt1zMOBj
	 nSRUvVHjgJz1R0xr+EKH6d5oDOdhD0KY7DMVqENCUt0Uj+BQF8s9pT7Sv79ck3ZA94yOn
	 Xtce51LxwuYVDB4G6HjgB+iFoJseojvshpyB04mmjVxWQINMPoBJYo1PxlAuhXVZeZiRz
	 R4IpQ6rZa79pdmYoWCOZJte6Vw8O4FivDK1uKbRE+HWifYEkYV9BFCkz8juMaK0tDwx2q
	 jCJJer7zSfHDmWhfgyaK5TDzTv/3tQO2+56bju4Y/UkZN82QUfbsVRUNnm1Rj4Q9eLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=g5DEyAhe;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356D1606A687
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 17:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 356D1606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=g5DEyAhe
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-38adaf3b69aso6878323eec.0
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 09:26:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565179; x=1799169979;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GG5ZVs781ga5NbSFgPAvP1B7296CmRbvDsnmn9w0nx0=;
        b=0jcu4mUl0GgCbRP6EfRIn/TAXUQ78GkFcliw4eM4DQ0haaF8Ta+ZPsN8yVCFwk5ISG
         srq/u0kO54KmMgWDIFis0pFYw0ckliMVPwpd2c+V5Da8855AS5FQLu30JdaXoLvBRlHG
         BgvE4bf9AKXsVSNRyPqfghrRjWiipg8pIbrMX/eJplJrvUd+olA2wZB0gY2o5ndwjl84
         y25IXr+nJc4j9KtDODbJGLKhSIdnsriu1RBmeR1hiWGdvx2kR0TmAEM1y4Vo2ipLPUwk
         CJhuya6SMYd/HDlaEHETNvpDlsmVeG/1r94enuG65omi+etwhKCzaGZlH3uo0k6ozQ8K
         dkUg==
X-Forwarded-Encrypted: i=1; AL+hErFXgXIvj8Za10KejOqKCehc7TMtf7EPz10DkLONg00gNjN8/QVDznrVG+uS7TQYJEmbkZw=@lists.linux.dev
X-Gm-Message-State: AB4q+uEYnnNLm/dltWasVo+DDC/A5P49GviZY4BrUhPra9oK27u+NTH/
	sAbLoDvPlz4Gefz8mizN+g2uI1zLzMzWUpkfhhO4d3fmkjHioASGAuC3vUM/HTpv5oCZTmzTaA9
	qBY0/V8ERRtlDEiagaqIBgpAwszBIcPDR6h1X5KrAy6AgWQ5qjJ+IXGw5JUERhLiz+0zLHTO7b9
	H/qPZPq0E3YHnKJTG3NHqaMDYuqwdKcwJW7jiRI7+jg1lsk10f4k0u6IIAaEMzj0aF+vaD/xQZo
	JVl5eSAc3fP
X-Gm-Gg: AZFdTZeLsT57rjMQ80m9iPbxRoSIo347iWW0ELIUK8aI94ciiSM+bNrVsBgCTjsARgK
	H+7/2w/vPfxuvMnPKMLyoGXL34gZ/+JkexhMXKXo+5eeC6//CfsDItahC18i6S5adDmgIMOQpPM
	hlRE/thN2E068SzgXN+sHmzixAgV5J0zKKD0f//dtwMnUfRXqA6ukGKfCQGG6eUtx/NoRPxx1/w
	g40g5R1e8Pzp1OFWLu1LvrucsmKlg2jkaaBSYxEHfmzMQoED9CpNK+WVWQTecOlvt/fPzGq1DIi
	TgfViGuabVndOWHYvuC7LtGx2FIUCgRynwPL/cGimWRppTq90cChoKpW4ID90g7T9+9rvGTVBUD
	7wf6LorK2U6oEab2oYbAwcK173Xv9VrO+WBBdiBSrldkUJ0aHHBqfSqbFIx5r0PA+AOt45ISbv8
	1jv0/O1GK/r2sapVQe8J5aSrbNMWVvlldSJA0yYyMvCyEuMPgT8DB3/g==
X-Received: by 2002:a05:7300:7c13:b0:38d:6912:4bed with SMTP id 5a478bee46e88-38d69125314mr4386053eec.25.1798565178867;
        Tue, 29 Dec 2026 09:26:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id a92af1059eb24-1cf68777c7asm595249c88.3.2026.12.29.09.26.18
        for <mfd@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so9370168eec.1
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 09:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565177; x=1799169977; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GG5ZVs781ga5NbSFgPAvP1B7296CmRbvDsnmn9w0nx0=;
        b=g5DEyAhes3BHX1eAzYEeI3D0l84FGXy44pUN0kV7+WU6CkxlMVvF7NQCC4pidc21yZ
         2Yu+L65G9We4R8iyRFlIlbD20fjb2p89kf03RK1u3IXcPVhWC/QVrbAo5eBSjFsPvNWp
         Nx2eqhYV2TsKLAubmCu/MBG9PdPO+bNk29Opw=
X-Forwarded-Encrypted: i=1; AL+hErGScyWzH3sQVlKU+egxvtiOEM+6XTAIg8b7VLSIWbQc7zH0UZiBmJ4Oc02qKnMv7nSDPrU=@lists.linux.dev
X-Received: by 2002:a05:7300:578b:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38b277d112fmr34480535eec.30.1798565176892;
        Tue, 29 Dec 2026 09:26:16 -0800 (PST)
X-Received: by 2002:a05:7300:578b:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38b277d112fmr34480473eec.30.1798565176187;
        Tue, 29 Dec 2026 09:26:16 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm37612044eec.18.2026.12.29.09.26.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:15 -0800 (PST)
Message-ID: <75ee23e2-52a9-4779-914e-2572c9b7890c@broadcom.com>
Date: Tue, 29 Dec 2026 09:26:12 -0800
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
Subject: Re: [PATCH 3/7] pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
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
 <20261224073316.285601-4-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-4-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 uses the same zone control layout as the BCM6846.
> 
> Move the domain table to match data and add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>   drivers/pmdomain/bcm/Kconfig      |  5 ++--
>   drivers/pmdomain/bcm/bcmbca-pmb.c | 42 +++++++++++++++++++++++++++----
>   2 files changed, 40 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/pmdomain/bcm/Kconfig b/drivers/pmdomain/bcm/Kconfig
> index fb0c2baea156..66b92e875490 100644
> --- a/drivers/pmdomain/bcm/Kconfig
> +++ b/drivers/pmdomain/bcm/Kconfig
> @@ -38,8 +38,9 @@ config BCMBCA_PMB_POWER
>   	default MFD_BCMBCA_PMB
>   	select PM_GENERIC_DOMAINS
>   	help
> -	  Provide power domains for BCM6846 blocks through the shared PMC3
> -	  Power Management Bus regmap, including the XRDP packet processor.
> +	  Provide power domains for BCM6846 and BCM47622 blocks through the
> +	  shared PMC3 Power Management Bus regmap, including the XRDP packet
> +	  processor of BCM6846 and the SPU crypto engine of BCM47622.
>   
>   config BCM63XX_POWER
>   	bool "BCM63xx power domain driver"
> diff --git a/drivers/pmdomain/bcm/bcmbca-pmb.c b/drivers/pmdomain/bcm/bcmbca-pmb.c
> index 9a631b7b0360..d95a4a52b265 100644
> --- a/drivers/pmdomain/bcm/bcmbca-pmb.c
> +++ b/drivers/pmdomain/bcm/bcmbca-pmb.c
> @@ -1,16 +1,18 @@
>   // SPDX-License-Identifier: GPL-2.0-only
> -/* Broadcom BCM6846 BPCM power zones, accessed through the PMC3 PMB regmap. */
> +/* Broadcom BCMBCA BPCM power zones, accessed through the PMC3 PMB regmap. */
>   
>   #include <linux/bits.h>
>   #include <linux/mfd/bcmbca-pmb.h>
>   #include <linux/module.h>
>   #include <linux/platform_device.h>
>   #include <linux/pm_domain.h>
> +#include <linux/property.h>
>   #include <linux/regmap.h>
>   
> +#include <dt-bindings/power/brcm,bcm47622-pmb.h>
>   #include <dt-bindings/power/brcm,bcm6846-pmb.h>
>   
> -/* BCM6846 BPCM zone control, in PMB words, with eight words per zone. */
> +/* BCM6846/BCM47622 BPCM zone control, in PMB words, with eight words per zone. */
>   #define BCM6846_ZONE_CONTROL(zone)	(32 + (zone) * 8)
>   #define BCM6846_ZONE_DPG_EN		BIT(8)
>   #define BCM6846_ZONE_POWER_DOWN		BIT(9)
> @@ -33,6 +35,11 @@ struct bcmbca_pmb_power_data {
>   	unsigned int flags;
>   };
>   
> +struct bcmbca_pmb_power_variant {
> +	const struct bcmbca_pmb_power_data *domains;
> +	unsigned int num_domains;
> +};
> +
>   struct bcmbca_pmb_power_domain {
>   	struct generic_pm_domain genpd;
>   	struct device *dev;
> @@ -86,6 +93,26 @@ static const struct bcmbca_pmb_power_data bcm6846_domains[] = {
>   	},
>   };
>   
> +static const struct bcmbca_pmb_power_variant bcm6846_power_variant = {
> +	.domains = bcm6846_domains,
> +	.num_domains = ARRAY_SIZE(bcm6846_domains),
> +};
> +
> +static const struct bcmbca_pmb_power_block bcm47622_crypto[] = { { 0, 1, 1 } };

I would use designated initializer names here to make it easier to 
review and understand how this gets assigned. Moving forward as more 
blocks get possibly added, it will be more maintainable IMHO. With that:

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

