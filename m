Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856168;
	b=fLrppUGSkB00iaxjl5VCRLcTi1X1qTgcOGoXu2loNRuvOLThgo3L2FwMY8XHi1VNHfxQ
	 oH7bCPi5mTGgi6/RW+5ixea3C2S17oPOYahZghCpe5Yqkf8Se5s9Ck99Ni5hpr75Dg5B7
	 6j1DqfVK6BwmGuGUVAiErOyNlzA1AHSY4ESfRXrRK5PAsYackJvsoVxnj0RpHqL7LUEgq
	 SeWqMlFrBKfHHt7l3THKSmxrAFQpoCmsL10GluB1w7ATTiOSL/vIL+RVAPriODYt+aY7j
	 6mxx7CIjbb7S6yIBM+T21aeOUAY1L0iHipc/52DI5ZDVxmeDFTMAf2Hykro+mzXQ3Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=;
	b=c6T2Ws2eMgJhSOLRultGL5NHOrWn4wRgWylr+oULfZArC/23dDF3WRsCO+MYegQ1f4iW
	 DmvxhGHq0YaywcOf6SAsl2V81U8f7qQPGOGumHNdbkJIhI/J/hWFg8Q45vf0Ov5mazsN3
	 NO0McS7YYou6tqkrES/yJbuNFBZLzfqxL9uEJ1qRjypKs8SQqMKnMLUZvGcXCFXP3Lw1/
	 B6fXwxRXEK/J+I3tz02OlGANXe7MUBv6Xfl20IgrBvz3CL65LvNQsHlREhqzFt5+aB8sp
	 QFaH5oczIR90mqHSn9kJ9Inyf5tbdShyNA2Y0jaI44ZZj1utKAI+XNh6eKz2+G+qJQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ncr31r5a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BywC0CCW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD0E606A335
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 12:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD0E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ncr31r5a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BywC0CCW
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV6wb3464423
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 12:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=; b=ncr31r5aHr9GJDcd
	tePof219fmyyKfZl+S2IoeppNDYszEvFmr4sR+DQUl23D6DQ8LWSBzsCpdiedkqs
	r+421mRypjUmMAASU6OEvGJq5ZQ73y0lVisB6i/Ji1fA4uSVyGZGPF+KP/LEwi9u
	w5ojYXV6klFmPojfddxkkhUgkuWkhm/1u+6yFNcgzHrdXnqV414mnbLwZyUTp7jI
	onS51LWkDIvQzMwQDJB6uehvoTSaw4HFBP4f2croOAP14JJV7BAr2eLaZhPieqAC
	H0nwlScRB3oSz0zCLyT5rkMMeEAE2XSp6raQcA4v262RIyieP9igtqBg5BzSWubc
	sZoZAA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyg84s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 12:29:26 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7dd741db23cso119878137.2
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 04:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856166; x=1798460966; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=;
        b=BywC0CCWMdd4XFnynZ3E26F6PNkZbFcaXBhQSq6mufLgBZaxZfcefWgHB5m7br+zL1
         Zxhplv/Bm+7aaechZCO5Vpc1KbuZwamxoIXjWvU676TuspnXEa4uYA3mJlBDpESpmTXb
         3EY/a9QujjJ9zx1fftWNxdeBImsUoCt6QIGRsmeIuibKwzZSQQM29b8uCPWWz3MlEwZN
         g/taTspAL+lA7pT65QgOBa+ByIbNtzSpyrwS5pXFqxVPWnC8x4dPaItoyDbbPfiUtf2G
         r94HSUmM73QJPWHaLdAH8EvrINSMhc5ckSrXwzIMjlhSqOmFjhzJUk964YfWFkK1xGIN
         15VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856166; x=1798460966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=;
        b=oazPMInC0aWtRnE6bcRJ8OrCOnXhvdLo7VqeU9lqvrEWkEF5lST7qtw8FjIgJsffHw
         hta8MinxzqDLZudMMqPaVg1NkXd6NgX8lPThJJLN+FBOUiDM5hvwA8Sm7QENgkPrbMya
         xXm/QdBLYZxUw5fMSCzCVK41Jxyn6gEZXSY/g8XvkFyl7kRWnz3P79mJLHcbGfMRRfbv
         dl4ZvChxHRgOVyFH+Jy9PGD7kvjYWu0LNFdtKf5AsAm3FoLjHcj3qVpqaXFRPq5A5Gc7
         3qEaCdx75vjx55KanhFcWIdFY7JYB1D4fa/ceqvWVwXekClkMYkeIBr4uLitAbLoVSNB
         j5Dw==
X-Forwarded-Encrypted: i=1; AL+hErF6BBwO/sq5SUlYNPty2f/DUo299qMXQbhjdAm2/bY39AZgKO371lRpzsc9nPREBDiWrec=@lists.linux.dev
X-Gm-Message-State: AB4q+uHZ9UMdH2uKNm41LnJTUhATthtTpeI2vOXZ5t1cDyVfW4as668I
	IbYD0fa2yCKFzSqC9Cn1/8IgKDIMFwAICiakRHA33vYuhErR54nKC3PUzO++0YovBT+DkqcWfGQ
	tzEiQ0jPTt0eTqn1RmSLkBU2VOoGgbCei9ep4kehFd4XaEi3fk6HR4Zo=
X-Gm-Gg: AZFdTZcwAzGCwmoT/w3AZSRGHkREtA1KJpgQpQO+jS36bsGB7eUKA9BNoke+TkaE8qB
	5oEFguSmmcHmcJY17bSudXA+jCkezkxlb1Ef4G+2aIcu3P4+8oqpVhAeftmp6YCVT2Z/DDyINiI
	xhbi9hBpWm0DMKoO32UJDwKQPUwRck6ybDqwfFQpjdohZ2GyqVcB5LQcp5msnqiSN9n6sBPDMdr
	PWDHTdj6Z2B+LCGi8swpY3IeJ0e4Kn6keWTcLD8JaY/1z5MH+4iaUBGGWPzS6F93Wh2qQR+aIzE
	qPhz8OnW7qWuK5+xa5E7KsXFoOqYesu70fJYYlngVnqKgSh3RF2l7bGR+gzelxzUurtWyBC1FXu
	RQn98s9UpPzBR9B9qkBU37FaAWpwmzWD4ADlU01+2BvmOkAKEEIWNnzXcKs58XRQ1LbIcW0gZYs
	Pd+RzQ4g==
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd9019a3eemr1880593137.0.1797856166216;
        Mon, 21 Dec 2026 04:29:26 -0800 (PST)
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd9019a3eemr1880558137.0.1797856165741;
        Mon, 21 Dec 2026 04:29:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca76bsm166756366b.19.2026.12.21.04.29.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:29:24 -0800 (PST)
Message-ID: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:29:21 +0100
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX1wMGyxidEfHv
 ItiDkSm/dpjriMvTHDvV474w+yUBhQKeYlisK21gyLHVZq9HYCS5qKqs6CBnactDS/2iy+xwgYN
 7+KhnXGYA9mssjAYTjo8FsABJ3g8Hqo=
X-Proofpoint-GUID: C17qTsS-KUaoS7nNsqp3fp_TxLsDndK8
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b291ba6 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=6H0WHjuAAAAA:8 a=PxcQtNsWjO9aFy6V7pUA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX8IzNlH88so/N
 bbU8/cVl26f91/8QVrRoQzr8vE3j+3/yi1APN6ZqXedAf2DVe4LODqMBdWdZbGIEaG1ypZz/Ysx
 SeI8fYXvM9CymrrA2FmErW+Zm9Ri1x0AREdpVoVoIYsh4L4eYwMT9Iul6mFXxzanDKuHgZP+V+O
 CnIvHz/s+kdXYcML0tkxIChLK8oDRkR7Iz5b5t+bjxVeSTTuQ88O6571I0iHXLoxIdTsjTtOF6N
 tqq2ETxc2sW4Hmx5CinvjF+yUxoLHYgQwoCDv5z/Vo2Vbt4OqjgelfQu1fweLEpX7glNCj2AhVA
 nnDM9B4F3PcB7YSiTQMrqKLtXYM4EeYmkS9hW/rl9LFnCRvx60coaYhI0Zl54tq43yFoOL70ol6
 fDZ6ysu2DsR0IsGjbtLjp4YL3vRcWrZw2sNxk+l/f8GNashWuz4kqiFodNCJV1WtEy7Qfwmwx1Z
 Eaecd+YGDBN/sY0xN4A==
X-Proofpoint-ORIG-GUID: C17qTsS-KUaoS7nNsqp3fp_TxLsDndK8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/18/26 5:39 PM, Luca Weiss wrote:
> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
> function 2).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> index 565752af2204..b846af3f5ec3 100644
> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>  			status = "disabled";
>  		};
>  
> +		pmk8350_clkdiv1: clock-controller@5e00 {
> +			compatible = "qcom,spmi-clkdiv";
> +			reg = <0x5e00>;
> +			#clock-cells = <1>;
> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
> +			clock-names = "xo";

I think we can skip the -names here in bindings

> +			qcom,num-clkdivs = <1>;

This should be a hardware fact (# of instances of this block)

Konrad
