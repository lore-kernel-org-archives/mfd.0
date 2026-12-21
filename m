Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856556;
	b=3lnWKmE0aq37HM5HeoopVvmF9N2zDve9vetHyoJtfQH3F03VdurzQmdzU4kRm8md/cDZ
	 XhqIOoHrm28IjE8svyXWW9uJqt0fS4eoUE85ubZMvdfZmbFLBAjnUyPJvqA5CMgKsVXZx
	 bAP2999kmUD5hbPK7iYBtuMtaod+/N6q6g3uCqmmlnNDfHHWLKRDF4RakOAhWDAuxawgQ
	 H+pOYxAE/5ELPoG7dpr2xuS+DgQaNZSVN+VQ94f+JMrZa58EoOA9XFyuNCWe4JjfqGnex
	 XEI0DV8QJWcoT32N8naoG5j9PJZUMrT2SMjgQz1ATW21qKza6BLk5896yGnB37Q6Bqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=;
	b=OJiql6dcwyeEycwI0d9q+oYxx1Yz0sP4k3/apgqVKLzRsAKdkx3tdxfUAwmaA0uwcaKQ
	 c3Rdr4TvUery84zc/gcrRjqsX7FlpiSknwl6RbQgZyIIdPKw7K/tMIUxs1iMB5pYBYAZ6
	 yXJlevuaBjNkiafG6Sq+uV/Ich12QUv3nHzlJulwEUXEfWacdE4tnXEtLL03UTbs8hRK8
	 Om+HpGqdM9fXDjhUQBN21aCC+tybCbD8b2Ljygbg83+UzgSl1zxmW3qnCeuCs35Qr45Wo
	 6KAdFEogH2+y5BDNIdPwUcEWdJSl7NdHYXlEF1meb0/Rr0djehK/v7Ey+ZUpESSHv9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NJUsPn/F";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OXY+WBjO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F5A3606A335
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 12:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F5A3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NJUsPn/F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OXY+WBjO
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUxu61885950
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 12:35:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=; b=NJUsPn/FOhFPauOM
	sO9mglGq7sbEgxC0Y9gPreGazAYwpfzBKbA67mwwYevBGzAFB+LJeThF1HuvCX/5
	dANGHfbKNfYhi8mbwCEf9SsOtR6WFeBnyPWEUuMPlVH49CMVjJSb3kyH6C0FsF3/
	oUBeoQckKbUtRK9MSwiscYsp8/elreIephFBoPgSej0ncoZ+PL4wvO49qFOGrMOi
	gYjNgT3ykYHzFBhG3f4bgsTbC06S0TNK8z85JA993iR6Tq59PluRie1ilxSougPy
	Tw3mTxTxeXeC5L3/laYNXd+vQ4+x2gAXmrbr2Ruy5Q8TyOL47Rs4EP97SF09F5Ac
	jrr68Q==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgny5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 12:35:55 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1dba327ecso40726e0c.1
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 04:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856554; x=1798461354; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=;
        b=OXY+WBjOVO1q5SzhGzpJzk1ZUHe01mkhZE3IccrLKdjW0Z7EW5CB1/qalWUYkpe6xI
         y9ILuTZoOjHkV1clSYl+EgbQJdjC7SIxrz6Yk9YQquPwm21rYSI5Cwd8UjEOlYC9nE3Q
         qgJOBClXHPc88Ohg99jyvh/VnhOjveTbcK9e/wvn7MA5iSpst0FwPS9wZbAEOui6sbxO
         7TOyEqT0glrp4Dgs8jmPGvIm1fPUDavGeaYbzOdxoWeh1K4bJhZH+jWMF9zf8DomFWMF
         DCfwAygUujKGCdJfXUHfmn69frrZ9l/16EYBVId9Z7mwO3W1ERWhrtwFq5kALWXTr09D
         0GfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856554; x=1798461354;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=;
        b=BtbVugBA9Z9ue7CrDhRGdWM0QWvOyIng19ZDvu9tEJvL+LlzIJF8VBBN4AtYWksW3U
         ykDoEAVPa88BIqxSauD6E3LjsWpWYmD9BAlnW1+ilEHpcG0ZgCXBGRbgXvs2zKjZigWp
         QvCt1kJigA25uGs9jl1ltoGzSYWjEzTTjfM07FuZ4JzoNEclDHo4ZX9SAyyXdxPggiXH
         2rowK9I4nyEJOczOjlgcjYpFamsRnFnWAk9Tusqd6AWLOHkIYdeXhlIEg6uR/jXnFHga
         NBKqcvlEWSDXTMl8Dm50ngoEa99vQUcntR+VbqMGApu6uvYV2cjYVauyNnSiHC61kVdY
         mrxA==
X-Forwarded-Encrypted: i=1; AL+hErEdAb+6StwH7rxhN6SGbtsMV6HXypORZUaGGGzgfdGNGOUXNa32vDHGFk4mzu2xb1d/sc0=@lists.linux.dev
X-Gm-Message-State: AB4q+uEAT14PVNjro0Q5brFZ5cDN/BViD/bC22vri0Gzam4WLlvhdYE9
	O2Eco76sB6K9pnAmrZTEdXWi0nTS7Mcpl+QBxTViof3WMVqfENjgsYuHRitP4/C4GSDiitAK2Wh
	h7Kg4hArT+4v6H5az8Lsq2m16e2GpayClqtJdoW4V5KPe+OA0n2p0y8M=
X-Gm-Gg: AZFdTZfrJwT9HGY0PoSkMadUlkdictJIpLLO2+UPNROLQOZUpcBNDHIRUryD0Cm8BmG
	CFEXtBp/lkqosMn7lRiEpj5rfXPdd6+iuKbi2/RcKiCkvvfUqH2dNmsae5G8L73v//TkgKwD3XO
	RvDuHfY0mjVOXNafsE/RySNIKHuaxcDpuxk+rVOF+UYDuV73/cYwoBIj0ocLd1teVSADYVHjr+E
	LRa+ieYQzQwdHc2PNmOUj8DBlG7B/aC0VbF8xYMHyFve8H+zzWsDEJWwSgIydoC7oHeHR0+8xkl
	qO/nMD+hvmAPtVGMfo6WSmvMQ1FHGNqCNw9xLaS3Vl9WWMhcbz1XcKwbN+tLehC1o/OFPCDfN3c
	Iy1G6owVS68A6VswvO7feOXnht0Gce8+BgZmgnhbsVgHU6/PEYGh5exunWGru/Fcqe8e1iDNvn3
	zSU+gAAA==
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1626194e0c.4.1797856554164;
        Mon, 21 Dec 2026 04:35:54 -0800 (PST)
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1626161e0c.4.1797856553709;
        Mon, 21 Dec 2026 04:35:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm168416566b.81.2026.12.21.04.35.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:35:52 -0800 (PST)
Message-ID: <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:35:48 +0100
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
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
To: Luca Weiss <luca.weiss@fairphone.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
 <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b291d2b cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=6H0WHjuAAAAA:8 a=FearJ-wFB28NQ9P2VLgA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: VPC5irV3zjVKgKKONf-eVaVZAxMV7UPk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX/j3yINtI3F6K
 QQgTy1hxdixST+R4xfDQS+axbzFJE+x4w9Ep3393GKj/dmiEmbkjYkmQRhWIA954heJU/3pUQD+
 m0umThQpfzR3WsT9Db1InTfVPem7oFQkk82vAPKMojT0e+2Lne3Y+XWUp4yRh7UDlSCJBFClxZG
 zhYXlKgOE6FQsWC4wRmV0DpiToe7ggiNV43o4qcQNW880RwZZXAGuuGhWVr5asNH8/QJ6tifgeF
 pXy5iy7gJ9vOMiDdtK1Knowogfjksw7SU/3pinmWJKq45QEOmXgirs2MTlCrrUxj2annl14NfkB
 RvCe682tNLHJVdA7Kmc+feuhFxXZCCAXTl4goKvq0ydJ3vGoKlF9xA9Rm0lyzux+/e1AOZsJFKz
 yo+LRcIAcieUZeJSilmhG89gPm6TAMJPa5pZZZxkC8eSOAXtSHB7IAD3J4O4R0asu/7WIbRoMoc
 2uIZfl1O0I0psrhySJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX0+70qsGHA2tB
 GPFaE7rIwtn7EfPincZV1LgF1OIOqqhwFBBKgPbAvDmeM8SMrleZr0rNWEKCq+KAsgCvm4CQMiI
 Vz/eH0eJV6NkLg537PtzpmIJxyQ/GUU=
X-Proofpoint-GUID: VPC5irV3zjVKgKKONf-eVaVZAxMV7UPk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210031

On 12/21/26 1:32 PM, Luca Weiss wrote:
> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>>> function 2).
>>>
>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>> ---
>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>  1 file changed, 10 insertions(+)
>>>
>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> index 565752af2204..b846af3f5ec3 100644
>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>  			status = "disabled";
>>>  		};
>>>  
>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>> +			compatible = "qcom,spmi-clkdiv";
>>> +			reg = <0x5e00>;
>>> +			#clock-cells = <1>;
>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>> +			clock-names = "xo";
>>
>> I think we can skip the -names here in bindings
>>
>>> +			qcom,num-clkdivs = <1>;
>>
>> This should be a hardware fact (# of instances of this block)
> 
> Are you suggesting to update the bindings and driver? Both are a
> requirement by bindings+driver currently.

We can surely drop the -names requirement (as it doesn't impact
anyone) and use index-based lookup (since there's only one input
clk that's trivial)

For the other property, it seems like there are no in-tree users
of this anyway, so perhaps we should just add another compatible
(pmk8350-spmi-clkdiv or what have you) and not require it there.

We can then probably drop the generic compatible given it was
never exercised.. Krzysztof?

Konrad
