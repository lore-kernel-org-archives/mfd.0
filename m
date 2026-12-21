Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852966;
	b=pWFLGpINjtXeC3W5hcrzf51vuR0KYhIaN3G5ctgTgM7lGL+rTJ7l3V+/I4e6AxuxzcB7
	 +TnePuC95vexmLQSd8SGouS2g5bmTm/qwOYImHwCdMDioRaE/zwsslJYj9q5aAKk4oJLy
	 IL5IIsoatlVT+HdfNxnDSc9a68JTAwNKN3RPYBbbN3AxZaDv96K2qpti089z8sUGxskPk
	 KxABZ/sRvw5hArsYngSij3pHrTrjrKNU/Kz2Xy2Ormg7K0Q9WnQzkwHD+KJBId1TYfrf+
	 dRkLHMq4J8KqNPfA4xaMdrxHrMv0XPOqlXXc7yJ1paKGNtgZtoi3e/1Ea+46lsfZ3ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852966;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Gb2Ff5ym7RXt3MDi/UjpPrTvDdTCIDsvQ3Uj+iJ+UPw=;
	b=VqkdJfCK9EN7hh0Ye5V6m6QAipatpA7GicJ7iRzFlYYZtfply8X+Y0MgwCHUYVPJmp0J
	 Vw5DXpakfrydgf/a/wsGlHO+nuIzL7FIH2HzGaGwve/wJdJ7gputC829rTKQXU0Eq8sdj
	 m40YK2hQsLcDkISzXJM423VBvuYzuSFjiRHTJ6O17lUCjEA1v9+2vRNTtFm4EjLAWYSPD
	 FxDJ5kQgmeHloKp9LI1zXmTNy/u10Yk7NIzwfKNBoww/1m5aioyqUpBDsRYvKW7P2zX2N
	 kWdg4XzHvYA8aM87+SKkY8F1FrnE4ZkrE4sgRainl3bEySDuAAPsA9Z9tQo0eL1w1Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KelLZAZd;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33759606A685
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 11:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33759606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KelLZAZd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797852963;
	bh=CvT4RD8HHLYoFUelRlNBm6RLKrwvoASdGTgBOeVMLGU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=KelLZAZdpClK407m5W5Ovx6zC5V+c6ftcGrQl+0HkNa0iaW0I5pMOXbXBxTXN0kK8
	 /sFm9kWg5wAlRu7QhYxlnUDwv8iPkuVCR0/JcvEvnwMGVbLcdf6CPGKAdxh5RtmsgZ
	 mRft4cNfoGOxahIVlCDtftJn0jkVmzFlREbEU25O9CtTcZTtaL7/+OYHedPtAFvt/5
	 QiDM+yxqbuD5x9JLqZN89wqZw0YykvKO6JsZGNqO9iCNyRpej2pz4GHyjeT4vkCEcd
	 H/VCM09kY2o2SZXGwW0SzdZLtrDO+7izO2osqMzvE/q3jc1OHwgbnPrn+ZrrTe/COI
	 dE6wFh6SHs0Vg==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A95C017E0311;
	Mon, 21 Dec 2026 12:36:02 +0100 (CET)
Message-ID: <9b703128-d239-40dc-89c8-6b979660106b@collabora.com>
Date: Mon, 21 Dec 2026 12:36:02 +0100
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
Subject: Re: [PATCH 3/3] pmdomain: mediatek: add mt6768 support
To: rva333@protonmail.com, Lee Jones <lee@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, Matthias Brugger <mbrugger@suse.com>,
 linux-pm@vger.kernel.org
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
 <20261216-6768-pd-v1-3-290fc3556bfb@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261216-6768-pd-v1-3-290fc3556bfb@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 21:31, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add support for mt6768 SoC power domains. IFR (INFRA) and DPY (DDRPHY)
> domains are not included since Linux must never touch them.
> 

Is INFRA just a power domain with MTK_SCPD_ALWAYS_ON cap?

> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>   drivers/pmdomain/mediatek/mt6768-pm-domains.h | 265 ++++++++++++++++++++++++++
>   drivers/pmdomain/mediatek/mtk-pm-domains.c    |   5 +
>   2 files changed, 270 insertions(+)
> 
> diff --git a/drivers/pmdomain/mediatek/mt6768-pm-domains.h b/drivers/pmdomain/mediatek/mt6768-pm-domains.h
> new file mode 100644
> index 000000000000..f147fc33d418
> --- /dev/null
> +++ b/drivers/pmdomain/mediatek/mt6768-pm-domains.h
> @@ -0,0 +1,265 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +
> +#ifndef __SOC_MEDIATEK_MT6768_PM_DOMAINS_H
> +#define __SOC_MEDIATEK_MT6768_PM_DOMAINS_H
> +
> +#include <dt-bindings/power/mediatek,mt6768-power-controller.h>
> +#include <linux/soc/mediatek/infracfg.h>
> +#include "mtk-pm-domains.h"
> +
> +/* Bus protection masks */
> +#define MT6768_TOP_AXI_PROT_EN_MD1_STEP1	BIT(7)
> +#define MT6768_TOP_AXI_PROT_EN_MD1_STEP2	(BIT(3) | BIT(4))
> +#define MT6768_TOP_AXI_PROT_EN_1_MD1_STEP2	BIT(6)
> +
> +#define MT6768_TOP_AXI_PROT_EN_CONN_STEP1	BIT(13)
> +#define MT6768_TOP_AXI_PROT_EN_1_CONN_STEP1	BIT(18)
> +#define MT6768_TOP_AXI_PROT_EN_CONN_STEP2	(BIT(14) | BIT(16))
> +
> +#define MT6768_TOP_AXI_PROT_EN_1_MM_STEP1	(BIT(19) | BIT(20) | BIT(30) | BIT(31))
> +#define MT6768_TOP_AXI_PROT_EN_1_MM_STEP2	(BIT(16) | BIT(17))
> +#define MT6768_TOP_AXI_PROT_EN_MM_STEP3		(BIT(10) | BIT(11))
> +#define MT6768_TOP_AXI_PROT_EN_MM_STEP4		(BIT(1) | BIT(2))
> +
> +#define MT6768_TOP_AXI_PROT_EN_MFG_STEP1	BIT(25)
> +#define MT6768_TOP_AXI_PROT_EN_MFG_STEP2	(BIT(21) | BIT(22))
> +
> +#define MT6768_TOP_AXI_PROT_EN_1_ISP_STEP1	BIT(20)
> +#define MT6768_SMI_COMMON_CLAMP_ISP		BIT(2)
> +
> +#define MT6768_TOP_AXI_PROT_EN_1_CAM_STEP1	(BIT(19) | BIT(21))
> +#define MT6768_TOP_AXI_PROT_EN_CAM_STEP2	BIT(20)
> +#define MT6768_SMI_COMMON_CLAMP_CAM		BIT(3)
> +
> +#define MT6768_TOP_AXI_PROT_EN_1_VENC_STEP1	BIT(31)
> +#define MT6768_SMI_COMMON_CLAMP_VENC		BIT(4)
> +
> +#define MT6768_TOP_AXI_PROT_EN_1_VDEC_STEP1	BIT(30)
> +#define MT6768_SMI_COMMON_CLAMP_VDEC		BIT(1)
> +
> +static enum scpsys_bus_prot_block scpsys_bus_prot_blocks_mt6768[] = {
> +	BUS_PROT_BLOCK_INFRA, BUS_PROT_BLOCK_SMI
> +};
> +
> +static const struct scpsys_domain_data scpsys_domain_data_mt6768[] = {
> +	[MT6768_POWER_DOMAIN_MD1] = {
> +		.name = "md1",
> +		.sta_mask = PWR_STATUS_MD1,
> +		.ctl_offs = 0x320,
> +		.ext_buck_iso_offs = 0x398,
> +		.ext_buck_iso_mask = BIT(0),
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = 0,
> +		.sram_pdn_ack_bits = 0,

Those zero values can be simply omitted (so just remove both sram_pdn_bits,
sram_pdn_ack_bits).

Now, if there is no SRAM power setting, are you sure that the MD1 and CONN domains
should really use the generic power sequence?

That's a bit strange... and also, this SoC is modern enough that *may* actually
enable the modem power domain through a secure call - are you sure that there's
no SMC for that?

If there is one, please just use that - your device(s) may not be crashing with
using the registers directly, but nobody knows if there's a firmware around that
enables DEVAPC protection around those (again, *IF* there's a secure call, eh).

Please just recheck this part and confirm that it really works as expected.

Everything else looks good, though!

Cheers,
Angelo

> +		.bp_cfg = {
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MD1_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MD1_STEP2,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_MD1_STEP2,
> +					MT8183_TOP_AXI_PROT_EN_1_SET,
> +					MT8183_TOP_AXI_PROT_EN_1_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1_1),
> +		},
> +		.caps = MTK_SCPD_KEEP_DEFAULT_OFF | MTK_SCPD_EXT_BUCK_ISO,
> +	},
> +	[MT6768_POWER_DOMAIN_CONN] = {
> +		.name = "conn",
> +		.sta_mask = PWR_STATUS_CONN,
> +		.ctl_offs = 0x32c,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = 0,
> +		.sram_pdn_ack_bits = 0,
> +		.bp_cfg = {
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_CONN_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_CONN_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_1_SET,
> +					MT8183_TOP_AXI_PROT_EN_1_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1_1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_CONN_STEP2,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +		},
> +		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +	[MT6768_POWER_DOMAIN_MM] = {
> +		.name = "mm",
> +		.sta_mask = BIT(5),
> +		.ctl_offs = 0x30c,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = BIT(8),
> +		.sram_pdn_ack_bits = BIT(12),
> +		.bp_cfg = {
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_MM_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_1_SET,
> +					MT8183_TOP_AXI_PROT_EN_1_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1_1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_MM_STEP2,
> +					MT8183_TOP_AXI_PROT_EN_1_SET,
> +					MT8183_TOP_AXI_PROT_EN_1_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1_1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MM_STEP3,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MM_STEP4,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +		},
> +	},
> +	[MT6768_POWER_DOMAIN_ISP] = {
> +		.name = "isp",
> +		.sta_mask = BIT(6),
> +		.ctl_offs = 0x308,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = BIT(8),
> +		.sram_pdn_ack_bits = BIT(12),
> +		.bp_cfg = {
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_ISP_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_1_SET,
> +					MT8183_TOP_AXI_PROT_EN_1_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1_1),
> +			BUS_PROT_WR(SMI, MT6768_SMI_COMMON_CLAMP_ISP,
> +				    MT8183_SMI_COMMON_CLAMP_EN_SET,
> +				    MT8183_SMI_COMMON_CLAMP_EN_CLR,
> +				    MT8183_SMI_COMMON_CLAMP_EN),
> +		},
> +		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +	[MT6768_POWER_DOMAIN_CAM] = {
> +		.name = "cam",
> +		.sta_mask = BIT(7),
> +		.ctl_offs = 0x344,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = GENMASK(9, 8),
> +		.sram_pdn_ack_bits = GENMASK(13, 12),
> +		.bp_cfg = {
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_CAM_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_1_SET,
> +					MT8183_TOP_AXI_PROT_EN_1_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1_1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_CAM_STEP2,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +			BUS_PROT_WR(SMI, MT6768_SMI_COMMON_CLAMP_CAM,
> +				    MT8183_SMI_COMMON_CLAMP_EN_SET,
> +				    MT8183_SMI_COMMON_CLAMP_EN_CLR,
> +				    MT8183_SMI_COMMON_CLAMP_EN),
> +		},
> +		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +	[MT6768_POWER_DOMAIN_VDEC] = {
> +		.name = "vdec",
> +		.sta_mask = BIT(8),
> +		.ctl_offs = 0x370,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = BIT(8),
> +		.sram_pdn_ack_bits = BIT(12),
> +		.bp_cfg = {
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_VDEC_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_1_SET,
> +					MT8183_TOP_AXI_PROT_EN_1_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1_1),
> +			BUS_PROT_WR(SMI, MT6768_SMI_COMMON_CLAMP_VDEC,
> +				    MT8183_SMI_COMMON_CLAMP_EN_SET,
> +				    MT8183_SMI_COMMON_CLAMP_EN_CLR,
> +				    MT8183_SMI_COMMON_CLAMP_EN),
> +		},
> +		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +	[MT6768_POWER_DOMAIN_VENC] = {
> +		.name = "venc",
> +		.sta_mask = BIT(9),
> +		.ctl_offs = 0x304,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = BIT(8),
> +		.sram_pdn_ack_bits = BIT(12),
> +		.bp_cfg = {
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_VENC_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_1_SET,
> +					MT8183_TOP_AXI_PROT_EN_1_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1_1),
> +			BUS_PROT_WR(SMI, MT6768_SMI_COMMON_CLAMP_VENC,
> +				    MT8183_SMI_COMMON_CLAMP_EN_SET,
> +				    MT8183_SMI_COMMON_CLAMP_EN_CLR,
> +				    MT8183_SMI_COMMON_CLAMP_EN),
> +		},
> +		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +	[MT6768_POWER_DOMAIN_MFG] = {
> +		.name = "mfg",
> +		.sta_mask = BIT(11),
> +		.ctl_offs = 0x338,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = BIT(8),
> +		.sram_pdn_ack_bits = BIT(12),
> +		.bp_cfg = {
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MFG_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MFG_STEP2,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +		},
> +		.caps = MTK_SCPD_DOMAIN_SUPPLY | MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +	[MT6768_POWER_DOMAIN_MFG_CORE0] = {
> +		.name = "mfg_core0",
> +		.sta_mask = BIT(12),
> +		.ctl_offs = 0x34c,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = BIT(8),
> +		.sram_pdn_ack_bits = BIT(12),
> +		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +	[MT6768_POWER_DOMAIN_MFG_CORE1] = {
> +		.name = "mfg_core1",
> +		.sta_mask = BIT(13),
> +		.ctl_offs = 0x310,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = BIT(8),
> +		.sram_pdn_ack_bits = BIT(12),
> +		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +	[MT6768_POWER_DOMAIN_MFG_ASYNC] = {
> +		.name = "mfg_async",
> +		.sta_mask = BIT(14),
> +		.ctl_offs = 0x334,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = 0,
> +		.sram_pdn_ack_bits = 0,
> +		.caps = MTK_SCPD_DOMAIN_SUPPLY | MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +};
> +
> +static const struct scpsys_soc_data mt6768_scpsys_data = {
> +	.domains_data = scpsys_domain_data_mt6768,
> +	.num_domains = ARRAY_SIZE(scpsys_domain_data_mt6768),
> +	.bus_prot_blocks = scpsys_bus_prot_blocks_mt6768,
> +	.num_bus_prot_blocks = ARRAY_SIZE(scpsys_bus_prot_blocks_mt6768),
> +};
> +
> +#endif /* __SOC_MEDIATEK_MT6768_PM_DOMAINS_H */
> diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
> index 6ec77ed0dd66..8a544f583f89 100644
> --- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
> +++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
> @@ -19,6 +19,7 @@
>   #include <linux/soc/mediatek/mtk_sip_svc.h>
>   
>   #include "mt6735-pm-domains.h"
> +#include "mt6768-pm-domains.h"
>   #include "mt6795-pm-domains.h"
>   #include "mt6858-pm-domains.h"
>   #include "mt6893-pm-domains.h"
> @@ -1285,6 +1286,10 @@ static const struct of_device_id scpsys_of_match[] = {
>   		.compatible = "mediatek,mt6735-power-controller",
>   		.data = &mt6735_scpsys_data,
>   	},
> +	{
> +		.compatible = "mediatek,mt6768-power-controller",
> +		.data = &mt6768_scpsys_data,
> +	},
>   	{
>   		.compatible = "mediatek,mt6795-power-controller",
>   		.data = &mt6795_scpsys_data,
> 
