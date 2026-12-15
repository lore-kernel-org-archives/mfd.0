Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326565;
	b=SoHJeGbrQGzS/nZOzarOciC1EGT/R5hpFB8e6YrL/SrvaEihIeS+b1Vcnoskhx+u9WgG
	 wm2DPeDsscF/n7eOZtzYDfutHmJyDJ+Z+97oiodDIxxAcqrr0g5euuJXpr2bKVhKanlFr
	 YtUPMyNMXmAYQ3TS3IGuHXZt/+wmCJ83JAu4yVGaWKzZJ6YujUQ/DqG0VfNjeiyyF23Z4
	 hqDVb5cdISZ0P8xfHl52rKOsKRwz7S7smBxYYD+1tR5L6NEr5vEvVa/xfVMjN1EQs64XP
	 A7PMezCNw9YjcTGpJTdkNdBySJKrvLwN9bW+Z20kFNlSo/kGnv+cI1NxKDds8UHJORg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326565;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
	b=PllMRua959SxUC1GBW04KM4gaOPGhWoygvHIZZE/zR7QWbaaTgYjuRBLWxD80czXOaLV
	 Bemz/V0bXb+8or3+6KczhRCDPfrwPTwK8auLO0HzBWkLlfJtjmja/kCWxAaWNOSGRalyW
	 DDp+lJ48grUdAIw6RwWmoCP8mrpJAgytCMu8U1RelmMO1Fy5sfqV4HZ/4LeXwY1q83x6C
	 nsDQWTPAB9aeyZ/cSIS940LhuscHSOWodUtEWlXkou+lkvfVrJhXfvn3Xzy24g//ONgic
	 h9A9quwHv67HY9B99HDNpIk/6qHPgFiEncHNw3M20AsnWz+i8N/c2jo3Ac/9XLTyQ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5ZavCds;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2iB7cdN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E1E606A32E
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81E1E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5ZavCds;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2iB7cdN
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nG2t1748712
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:22:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=; b=m5ZavCdseQiIYqJh
	nFCea/S1Fgo+ZfYl6PvjwQBAP+O+i8d5eChIcP3sNc9pDIIZiznSBfiYbr/JFkbc
	Jz/9BpWGMcXhzv8ES1fO1WIi/2pXq5QOceZlGL66Qz+j1Wqmnn2tSBh+s27BucNf
	XHEkOk3dHKQWe3Y9oBTdK/ehWOPuwWNH+pezDTKpSi4++WzlMNs46qRpfN8ZoALq
	/G9Loj9ISpQYJfyzOrK4HPydeLBIvnjeHPyDtmsi4f2zBzdgJJsdCLxobiLDOwC2
	N193fviIzbAazXgiDN5MCronhrMGdsYgMCY7zXnrr3xjdWxZw3cdg+H5fjDsCldl
	Mndy/Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0n7n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:22:43 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a7401e7a7so16320585a.0
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 01:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326563; x=1797931363; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
        b=g2iB7cdNCebEFqQb+1jkXgt7Dnk8uEiN3N+QEpKd4e1fvMVFp14hTIC63lbb96nRMO
         3LDz4lujpzU7rc+WLY7zzI0ZNeLzcREyJYmo9hw9QjPligqmEXR3QUOhE5vq+/wdOpK8
         a0638ZyA8ECrs908nbLxRlR4WaLKI814J4WP8HlGTvkSIklUvi/fE/+g+Fl+MwqGIkGx
         nnoXahsWd1yu3TiK3MkFDnyt9GJOrlnmsK/x11R2djFkHoR2eLY3649YKTNpL/is2r1p
         Xj/LnPqUohqYmZI1qy8gw+yXvgt3Yj/h3MJfznJnUkzncu5NH/oO/4AQ4oPgeguEdJyD
         NVFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326563; x=1797931363;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
        b=hOM0uaqJ25V4z2fOx8wl+Fk93Gn3Onuzs8CUQ+iv7Z+VTKrZG+vuBwjvgFRuFF6WVs
         5c2VSjPTSoIXKM9MfYDsrDKeP8qOinNTsgeSeoZomKc9cbrBfJnpyu6gE32rLzcOP2U4
         JJVTNr5WPdPx1PFsEt1hoKTXZY6Uqe9HaL7P7P01FMwSn4Xk7oT5T/F5slJV2v+aWYQI
         1cNb6n7Tqcwwr+PYKV0f7ZBD9P837ch85MYYHe3SXcvFp75TQ6m/83KsaREoA2FKVIzW
         p5DsMpTHgnKO6j30b/gFi/fAzTwMaB1Ql8a6JGdF4Eul5QfzSaCfZyc+5P0lqcap3HeD
         A6zw==
X-Forwarded-Encrypted: i=1; AL+hErFe/5sDhIySio7JFLo84BDpq6QlSM3JL05vrDKRp++eVJYC/jPEYAPfRd816uBUF6YVNA0=@lists.linux.dev
X-Gm-Message-State: APuU4Z9Sc8R2O+ChT6RMh95rEKKZrJN0VJSeXLyotB2ANsfwjXB1BYEM
	SLphoTD32TRaRlMVMmu4hg+OdWvQ5n1301TAbk+On0B+rJozYv2pg3pZTGFkokLkNtMCGqxdQjp
	9SiCJ62lPRe0P+fG+3ETWZbx6OpfPbi7JlgFMrDRZ4XEet3P8UMYHyGM=
X-Gm-Gg: AZFdTZf7DVZau7xuaye7KyACWXEZG0Bc9wopRtvp8HNqiQd69oMyaX49oC2zv2zFxax
	26z3qL0iW1f8tcP7kEAye4iDPua43iLuAcYBb1wIIQDmB3OIathBLp1g+re/PCQ3vnAwYqHrWyE
	+VfUpQ1YfOUtRhPX40xFTqp5cCJfIafGn/WT5UpKreu/u1KSS+nR0Q0JnTQjWbFBbACU+N+MXvj
	yqUavw0QNSxC0E5PV46qmE3aNcVOZBpCHMCajGkVnyNXxcFKH3chWUFX8vQqhBiY0kcIIxKeHdo
	j9RIMdmPaj/oBnQv0W8I09obRjqVkbzdIdH5y+ny73dp2jdiQWPwjVH5mu7debHWY1VRKomdmn7
	uITA3IZ86w7nYZznBBHjbpIXR+WC7kKJuXrtDNfNte/CyhS4Zu9J+EVa/oEDUOUmzwrdzb8Q=
X-Received: by 2002:a05:620a:a190:10b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94cae4d0662mr256141585a.0.1797326562602;
        Tue, 15 Dec 2026 01:22:42 -0800 (PST)
X-Received: by 2002:a05:620a:a190:10b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94cae4d0662mr256139185a.0.1797326562050;
        Tue, 15 Dec 2026 01:22:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625f9fsm515430a12.5.2026.12.15.01.22.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:22:40 -0800 (PST)
Message-ID: <49bab2fe-c887-4df2-9449-4ebb1f7018b6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:22:37 +0100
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
Subject: Re: [PATCH 04/10] arm64: dts: qcom: pmi8998: Add fuel gauge node
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-4-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-4-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXxOQCqFFxfFds
 TScHAFzXjyk9RV9aIutq+jdDrSnwnzbx0AwcqtGka0LUN4Ens7WWxJ2VwAvsb2ZGJTJD/woL4io
 0PmhdYA/b9mLyMgrEofvlGYbjpWJcxE=
X-Proofpoint-GUID: kVy9yyKI-LWWI3dKZxYLoXte52Do3xGZ
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2106e3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=6EoV70mRT6BXGxSURMQA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX6N275E4zU92r
 TeAlbH7+R3sZdFnRToytOYAjEZM9UeM+VYCITzPXZFwqJ6Y2SOzUgOXMrzz2pYWvuqXBKDGh1VN
 tTl1AqDXx1u+esocP5+tcgDrwRiZQ7mQikNcZbRooiMHaN40BYpuRa+EAmWQtNHV2W2HiR0ReX+
 QeqpklXwhdGF8TqcjbUdV2SnOW5qfuLlTi13ycM2t6y9utg/vOKvxbKd/iWoqfzvm2oDAVYvSiJ
 harK+ufVh32hOyjCwXjUmRI8vUcEyDPjBTdXUffPEqYZZjsK41DyY1N4jKYS8eon9CiIzuKcGTs
 CBbdjPxnckv5Z+pVQD71MsuTpsP7eCNdI5xjQLCAp9Ykk2eQMjF8gb2fiduyPy20vpqHdGtnabK
 BuYaV1sEUQIqmE8JOhmXOgpmzVzaXp2NuKsqUlU2KTUCO0lpopwoPS8OmKESXmovHbnvDEcnphn
 5dGijjBYiUWUeeiZSgA==
X-Proofpoint-ORIG-GUID: kVy9yyKI-LWWI3dKZxYLoXte52Do3xGZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Add the full Gen3 fuel gauge node (fuel-gauge@4000) to PMI8998 including
> BATT_SOC, BATT_INFO, MEM_IF, and DMA0-DMA2 register regions, all 16
> hardware interrupts, and the RRADC batt-id IIO channel.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  arch/arm64/boot/dts/qcom/pmi8998.dtsi | 38 +++++++++++++++++++++++++++++++++++
>  1 file changed, 38 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/pmi8998.dtsi b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> index c2e09179b1770..08002e18e4685 100644
> --- a/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> @@ -33,16 +33,54 @@ pmi8998_charger: charger@1000 {
>  
>  		pmi8998_vbus: usb-vbus-regulator@1100 {
>  			compatible = "qcom,pmi8998-vbus-reg";
>  			reg = <0x1100>;
>  
>  			status = "disabled";
>  		};
>  
> +		pmi8998_fg: fuel-gauge@4000 {
> +			compatible = "qcom,pmi8998-fg";
> +			reg = <0x4000>, <0x4100>, <0x4400>,
> +			      <0x4800>, <0x4900>, <0x4a00>;
> +			reg-names = "batt-soc", "batt-info", "mem-if",
> +				    "dma0", "dma1", "dma2";

1 a line please, also below

Konrad
