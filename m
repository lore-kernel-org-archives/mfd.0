Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669069;
	b=XnWAwKV5p5jzKrYvtbjmVa2M7eogbANv5Iq+9CXvX2o4J4gABYVXpfRMaItresCe4ANT
	 U32wP037/p49bPwBQ/6QPjgZvxIyEdzV6Ay3nPW3yFDCmlz8WpvDOLJxdKPyAU9otdvaG
	 PrO0RfjJTY+ZBnt3N6pljBtMyTdJPaSTxFnCP5gb4ZKo7NC+h9/+mqyZLBEzjDqBLXYql
	 w0KewbnhCQeo+04HtKdcIPhyX6PlGWa6ygKh33GaZmY5HkyQjxldC5jCnQRPfssTqxDt5
	 O123FIWrcUo8F7MIm5vivY5EvFRHo/D+SpP4FeoGuEKHuRd0BK4kKRMnHYbRUoz7rkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
	b=5FbmuE6VexxkuUUTw+Wuvc+QRYgRlMWrEp2t99QBoSgZ//THZoGHS9Vns1ywx1vV7+Xf
	 gXLrw4mfBLM1eY6DyVBT1BSlS71m92yDzUN10F9dSdNZnVKJjjyQ65KQWPOJlLbIM3iYl
	 vmHyIgvgi1nz1o48SdXW4AvWTvvgmItPMgDRkw12TTiO1pW99qtqmJaAPQ3J/RItfgmq0
	 Fw9sz3lzpbacWocXleGGUUv1qQqz9cJQVhshdJKrEwHcIppKtYnpgEZVprSDJomaiZqku
	 9UHw5BbtTtDyyiCiSukDBS/Rhq+eikUavCn6K2XiBi0AqseWHAJaRo3lfl+3XGEO9cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UqT3DHxE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33602606A336
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 18:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33602606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UqT3DHxE
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVIwS3215947
	for <mfd@lists.linux.dev>; Mon, 7 Dec 2026 18:44:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=; b=DQGcE642x5ielnhh
	QFcQ9aZsxBytqJ6qmhHrifW3mp9Rusx5eRXwFeO3WAWvZWW7oAri3qC4zgNUNEIF
	zetHukC9ddYex77mOk15LoDHcVyPHtRPSrNTt7+Kh+Pvo/ZaVfUBqsLKeB/VS3BU
	ySYq9yJlGw/tIf3KY0zXUn1pyCQcIJz2tjFsuak+epzzYDQM4ovIH4fdGSXT/tFA
	tBjxUCFLhYkb9e78PSYZmzNvttHoZkFSr/mpy3xW1mK3Fua2rT6bo7eLjbGco4su
	/9iZdUlyKuQ7XkaLagGdTHNaVlf5uO45CL2IM1L0qct6JkrEyonV6hVdjD1BdOaR
	d5dWSg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0uepg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 18:44:28 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so660398385a.3
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 10:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796669067; x=1797273867; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=UqT3DHxEywuuGU0t71l129/1j7V8ghAp8WiCGj/1EPs+d71ugsqgZvP8xVM8BvOwU6
         ml5u5LvuFzlD+WuQ+OohzsKznjMs1peo4eI78jMNs2090OHubpbOLrHu6pAkjI0tGZgb
         EmIBqAUhr7cOVKXK+s2VW/iUGWqJySYLUBI4h9VNsZe/oUkZ9VF4ZYmUXJv5WGmYT3dc
         yz1Z2+/yuh8uWo7FGwhiHKyMNyBwVDphFAfS6revciWcKW9SdfaE4MmDYfeC6q4dzv8J
         VhtSBFDUvuq5zXuzXiHozhRd0oEIQCdPVKBAyUa9Ymscta5xCWk5gc99e0XsWjxnml2F
         F65Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669067; x=1797273867;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=gwxrw/PNrJAj47KDWF0bg4b75W7L3HSCccwrfWLR06CsFTAhdRx01FgA1crarUQ8b6
         IR6LZ8RExo85mMprE8cgYWsVt+KvH8mCtGXI+kZlySt9MEpFgEMZMypTDznwgvPT/5jg
         w23bO1E4Pfdfw4axdcPb9ZFIoQTDvOngYTn4CRuNNeVqhPxEH0KdqJ6gYd7HChoQh6JI
         GZqvjqPriz4EqdpRwsP3gF2dVJoAwWfg6po/GTbTqLAXBlJRQdCFSZ3w3EashFP8gVN9
         zDOwTK3p7O2Fvh9/b/K+lfD4qF7J0EISODTxyBNNAISsz2QM5Rd1mi3LxIi/Sdud5U9g
         jnNQ==
X-Forwarded-Encrypted: i=1; AL+hErGbn7MHMyGXugySR2mL7TufUYW6s9hd/760LumoHm9PLQ5UL50Y6dCh+x379MmI1ib7Dag=@lists.linux.dev
X-Gm-Message-State: APuU4Z+Tnmi7UVCIwH/RPuyh5+sgB2NqCzDm9+FIe2zmXvYJjA1HOIWm
	vWVKVQhVdeYCfoF0Nc0MWl+bCLdF65VmEwesKDalV4WA++OY/2B1Te9BL3HxqAgPjrsmuEF/Yjl
	5PD1YB+8e5FJDI0k8ioxdKUSeAvTm0p3vPO9oeFfVUklnYkMct56WVvA=
X-Gm-Gg: AZFdTZdlVLMf1XSJaxswa3xG3wTV7I7hUlPjWh8Xqcj0H+F0RYUK4O3SGSK3Qg9R3Sv
	whqp3Dpa/79RJWv8OuuMKkyXeMcwDRVJvwuyGbppK7dmRGbHA99yjCi8JRzdDvlRn5sBJ0zb6MY
	TyzehGBDSAoPOb6S7x9+7DgUyqmgytxhsg0tMlQheyFIXzsmFjHUbKCsTG0TFPqmwfchDNdwtud
	RBJtSSCVXr5rw869kaqgQu6PsALr01lJOeiUy5BWWRsIxQJeay9AFuleqjQiH4aVba4kOxjJ2MK
	FTSeAezEEHdh3zZVtOD4ccttLkJl7wIof+NpZI8giY9P/lTe7ZOaOcfE8oudvPyHO+xeRyyvMFR
	naHa+elhWmOu5Vqu4zVgP17SfxsekLE5CJKDf5S4zD0cAK7/Ij4MvOjRceJREYGsjkWDLXM6w+l
	aSuUaDt0lBm4xBv8y70/g9vk8VqzM7VPOr/Et+e4s5sruc+GcjqKrZnz7NrTybFoO8Hp2v7t8aI
	pP7pg0Hct36SSu8AnWQ9i7cnaZAmyiqECLGUxmZwA==
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690789485a.45.1796669067349;
        Mon, 07 Dec 2026 10:44:27 -0800 (PST)
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690780585a.45.1796669066747;
        Mon, 07 Dec 2026 10:44:26 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5560a98be1sm111023866b.7.2026.12.07.10.44.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:44:25 -0800 (PST)
Message-ID: <2df09fd4-179f-405c-b3fd-6471978ee0b9@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 19:44:24 +0100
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
From: johannes.goede@oss.qualcomm.com
Subject: Re: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock
 registration
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andrew Jeffery <andrew@codeconstruct.com.au>,
        Billy Tsai <billy_tsai@aspeedtech.com>,
        Tan Siewert <tan.siewert@9elements.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Taichi Sugaya <sugaya.taichi@socionext.com>,
        Takao Orito <orito.takao@socionext.com>,
        =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>,
        Andrew Lunn <andrew@lunn.ch>,
        Gregory Clement <gregory.clement@bootlin.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
        Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Santosh Shilimkar <ssantosh@kernel.org>,
        Martin Tuma <martin.tuma@digiteqautomotive.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>, Lee Jones <lee@kernel.org>,
        Jiawen Wu <jiawenwu@trustnetic.com>,
        Mengyuan Lou
 <mengyuanlou@net-swift.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>,
        Thierry Reding
 <thierry.reding@kernel.org>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>,
        linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
        imx@lists.linux.dev, linux-media@vger.kernel.org, mfd@lists.linux.dev,
        netdev@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-tegra@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
        linux-samsung-soc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
 <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Language: en-US, nl
In-Reply-To: <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfX1bX+bkTYEEPo
 SBsiWhiEjdNmhKfEShnL+2QsN3tLru0sM/FtX3xOG0wmpJwM+pblloaJKwf+1BuJ7wWME9OtVSk
 Wq/F/PZilUZPqM87UzvX1aquj6CtkDu9xQfRqB9ZX+fM/jWlBoYfGNGjDnE0skXIng9SPvLIYNh
 g7B58/z9hiGfC+bGVWAHaJYISTENqo3yuUg4bp4BeDXHVsUtihgv/AaiBFdqaf3zb+YBr2G13Vz
 5u1oVSIYxP4xI0LJO4zgoDtAMAXZbi8mfmx4q85OGV6/SqCCnjfeOwpSK9HC1iRLLzndQX5VgNu
 SM4RiB3jYSXp2MIARL/lA702kx/h/Lq9e8yRp+raX9CQ7nI2QyRBo+iEKrqR1ozuG3dGs45/pc+
 R2dAjtGEEZzh7st5R2ZKFENHXPf4ykkytxplXVLvo/UqQxyPTuL7Hd074Hgay0mUw6R6ikjMVSL
 lsjR/oCfAZcDVpxRrDQ==
X-Proofpoint-ORIG-GUID: VP4mSgrJAf0szIUDTh5X5zYq8nCerCWx
X-Proofpoint-GUID: VP4mSgrJAf0szIUDTh5X5zYq8nCerCWx
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16fe8c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=cVjT5PipJKXvpAtJYvsA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfX2lY34sXvJVVM
 vcmdSbJar9gWKvRcjGiH5ABQQdpbjdOeLNf6dNWl3MJW8X24WMiZxYnI58YIHXrfYg34msZcm0P
 OTZNIAlzykP0DSMeTH+WZZcFOadSDDU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070064

Hi,

On 7-Dec-26 17:48, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 05:40:38PM +0100, Konrad Dybcio wrote:
>>
>> Clock registration functions allow the clocks to be associated with
>> their provider, e.g. to track their runtime PM state. Pass the nearby
>> struct device ptr to enable that.
> 
> ...
> 
>> static int register_device_clock(struct acpi_device *adev,
> 
>>  	prv_base = pdata->mmio_base + dev_desc->prv_offset;
>>  
>>  	if (pdata->fixed_clk_rate) {
>> -		clk = clk_register_fixed_rate(NULL, devname, parent, 0,
>> +		clk = clk_register_fixed_rate(&adev->dev, devname, parent, 0,
>>  					      pdata->fixed_clk_rate);
>>  		goto out;
> 
> I'm not sure about this. I think for pure ACPI device we must have a platform
> device as physical representation. ACPI device per se nowadays has to be
> considered only as a virtual companion. Rafael will correct me, if I'm wrong.

I believe you are correct. acpi_device-s really are firmware nodes which are
also a device for mostly historical reasons, but acpi_device-s should not
be used as parent-devices since they are really firmware nodes only.

Regards,

Hans

