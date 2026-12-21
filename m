Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845092;
	b=H6mx2Fc6l8IwJ8ObKjJKXkCuDKgH5qoYzttOdydhu/wp5ZuyZjgT+O+iLy++JqmGnZvE
	 QDqRvFKZHah5FBNEOLJEziQ7iKQ/3n1BfcLWBfXu6/sPLIIvuBmdfFOTyCDI4i7V//crU
	 hstzmpIl7hPxLV0VYPSSawAmWSPfuTYB1ReXqKgwynE+Ixj3ZT3Teg5duuV84vqdcLjof
	 bl1xxsa1VtbIsFjydh40zAipPfrXYO3+QvIusnB7qs/MfRf7c6nrhrOxZEfp6ZWVY1f6Y
	 cqFoQP5iUz+7V8WyvK+QR7YfcVUxFAHG+ZWyaMXex/k71jbh8jnNynLBXcA48oL5qyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
	b=q4bNkn4jcvDlJkhtjWHxrq0RotasueAODC67hINs1jnm8Lo779puoA8Xc0XXP4pw9Qdd
	 cYNV0fNTG8AL+S0qpCqXtbIqP8G2N4W0Kwwh0WchZXVEOXbWRNAI6I/5Ifj93SFK22R7w
	 1liN21bQAjjkssHT9YiBYow0TM+jYrA48nWIs/R1L986ps5kQU/gt7jLKaJfZPPKJ7Xo2
	 6QaH0jCIYtM+hqeHGdjmcEsK9Y/qi8KitMct0qeKf7IFqgmf/dJ1P+WgSqyY2QqxLkwI8
	 0chts5r0gWCHXaL8zyV+ef0u/pZAcmjQDv6Z6M4+6zxWktVpJN9oIT8k0S0dbiMXgGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KbyxxhI/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yby3vqkb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DA4606A33A
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4DA4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KbyxxhI/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yby3vqkb
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pevt2961617
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:24:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=; b=KbyxxhI/1NXvghG/
	UZY6us0sRAPL2+pLW3OsVPwUrfaT4OlvF4Zf2756wRzo1HWxNbL+fjAREsCrn8FK
	xqjvUgicwSedk7IikVvUqkF42MoyqDWM8O9b2w7/r7dWUdMVQuj0LjGTGQP0AYMU
	um84IDIcoxBBm3R9NugncRwA+zSHMxthlMMYbZbYJanF5B+jCDHlm7vfx0v1qqEH
	bkqE6fXTJQ/lk0HOYOyB1Vx4TPSHBkPzCo9HfT/lwTeYPXdGCHw1gNfH/q3QxEUc
	7RwQYhiTm7TTiqFUndizilLVcCXwlh+Xbwgrg5/YmiU59RGz1JN5U4azHzgted+C
	Al7E3g==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hwnak-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:24:50 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9248fd176c4so2406766d6.0
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 01:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845090; x=1798449890; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
        b=Yby3vqkbG/UENWvCsohHSBmBmolUD1uo4NbI8BEH1TgV0VT7MR9BPAwPCuUaM9V/4a
         t3gexwcrU2n+ZYD1hujEHa31Gm9OYGDEuKhr8HeKXCxgScqpWnb2hVxq8UP1qmAtixk6
         kICNE2325ePdUeBHRqCLhhACvQP8gk1y0GOdVcX8pttjjrgjXC2w2WSRAB+AzdNql00H
         hRgCZqZVecUL6COlJJqwlSC7gOioxmJJvMw2Lh/L6pXqAD3BxKTDwdMSss94K/Y7o6RW
         CogRCaXpxYCH8s9LSpU0VxykpI7051ibVEW7jz2038yrn3zSRmrRnkiDNeT7U+c5CLkk
         g8iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845090; x=1798449890;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
        b=DcwX0zjPTDO3dlOEySzBWJnleNaXedNBQoVN2/B0Nr95/DJga9pH+AnelQN/BLTe2u
         PuAqV6IxOeSsKUfcojCEOMP0Cex5AtRNn02brAq1xwlrfmQRv0n2ZU/rZUhL2c82rMb7
         ULdlxhAXn5psdtcBe2rqu2tNfaoGlRzDQe7x3Tpo84vQW3sf0hIokPKakgP4Rq7/BF3C
         yv+zWv15vhwKegEUqZTcTXBBojiQOO/viO8+VY4ULbi/XNIB6gFnY7Bvit1PH20+OjEJ
         FDnMxB5doqiFig3sonYWSHL07G90Cdzaw8kkedlJM9KnCK5c7YN6qXKGIET+MhesU7b8
         7Wnw==
X-Forwarded-Encrypted: i=1; AL+hErEW5q8L2k4CL4/DRL5vtCzxO2yoz9RvEEUyaiHYbOm1+EurACM+Pl/v429D5PEhrU/ljFw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGloibZRmsJcqF4WoDMdRbwFfbemggDo/WWVtGKiBmYhvAvV2aH
	4y4ViXsbaifF0WXHYTqeOZPNitu96HcdY/ELAavHdrrbuV+Id9dwJfzELeU6Zm3pmVVGzX+J9s0
	aBjLHQepRsEbacP+kpVSw2clsdZT2TEnt8LeYW4MiXSODXumpY3EehiM=
X-Gm-Gg: AZFdTZcK0zPn7wROXP4Zku7LTgi3JjweKeP048NSIT7E8PeEFe22LYVKPo8Hhtm/aBB
	SlvgE8ElJkX8upzfrskdc7dfoFNaRBixOOq8C3RVDWDo/hX5JOghCS6D/6BWAqjWQD1yyLdBxFl
	8Xs7DWAooPuwlGOF3JP/4d1F0u2GHkLL6F1k1tfhZKU6NLnCNsz3Xbi8eNmy774I0hrv22npDYR
	G9nNjF3EJ6cIavAuSYjlypt8Xdw/ErFNgSAb1z+kDT9fTUxKJpVPcksA/iHZUwn8LFgXeJ99i/M
	by3dDUdgeTjSXbvRF9NG1VOBDHKM7ZtKj6mw4fM7deW4HWGd3DrAikA4pt/4CUC/zC8CKPRf4Rc
	N7YtyxZyWQjK64PAb3NzQmaBlxqXmVru7iHg37N4trH2u1p5tTgvfVpp/vSWIdBhxsfncyqcLnL
	xNzNgTBw==
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr126086501cf.3.1797845090020;
        Mon, 21 Dec 2026 01:24:50 -0800 (PST)
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr126086131cf.3.1797845089405;
        Mon, 21 Dec 2026 01:24:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm159421666b.54.2026.12.21.01.24.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:24:48 -0800 (PST)
Message-ID: <73a81b6c-0ae6-488d-87a1-ec78caf744bb@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:24:43 +0100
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
Subject: Re: [PATCH v16 60/70] arm64: dts: qcom: msm8996: scale the CPU rail
 through the CPR3
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-60-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-60-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 9iSIVIO__dXz-hYgyFoRwU2hCuNr_Dr7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX+FrzPpUSAM4M
 VKA8OECbqb7NbMInjr2DZRhjXw8+pxKzWSSgQOsBATJvp0afI035piPygbT2EEyF4xbiwueu0Fp
 EgNPX0j7THcUIaHAztlFvHtpru3SEiQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXx9lxyc3ha1pE
 cXKPuAKe8dOdbToxMouk1xh86nqfRbcXO7WqN6dMWaaoTSkX9rvchctqEh6x1n3KuX3D2qpMUC2
 rMnQbO9UWIwg6EQSJyXT8tjavQUpabZguMWmMWbsNQKRy/BXX5amNlTbbSpPi3Mgtn/8BpxA2z9
 F934pLnmovSMoUcIdyYyWuXgfajaBl8pZj79xaGvVt3kzvyrIlAog4VWP8SiUT1miuLWURdxVYl
 k6uV/co7LSPUU033MJm3X0y7MbJLUBIPG5ubzEzGLdXTGvgzoHbUWZnFjBT011VcOSVq4NOxCTj
 8VvfuY56jKmZ3Jn4R/oySe9Iyz5fMGGs2HExVqr615Y1cep9ayQSEYPv+qj0LdCHVmlCwbhmrlb
 j16ndW2frbhfUTBbFCJq6W4B8CGwfvE1Q3c/fLm1kVF+3Qsg+mxFEq+9foqB7LUEPdShF2Hm4oG
 EFHyxxMQjr/bP3kq+aw==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28f062 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=zaS6FyYYpdT9UCeoIB8A:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: 9iSIVIO__dXz-hYgyFoRwU2hCuNr_Dr7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The CPU rail stays at a fixed voltage whatever the CPU and fabric rates.
> Several boards also pin VDD_APCC, the SAW-controlled PM8994 S11, to a
> single voltage, db820c at 980 mV and the OnePlus 3 at 1140 mV, and the
> MTP and the IFC6640 do not describe it at all.

[...]

> @@ -816,6 +869,316 @@ cpr_gfx_offset_voltage4: gfx-offset-voltage4@207 {
>  				reg = <0x207 0x1>;
>  				bits = <2 4>;
>  			};
> +
> +			cpr_hmss_fuse_revision: hmss-fuse-revision@13e {
> +				reg = <0x13e 0x1>;
> +				bits = <3 3>;
> +			};
> +
> +			cpr_hmss_partial_binning: hmss-partial-binning@13e {
> +				reg = <0x13e 0x2>;
> +				bits = <7 5>;
> +			};
> +
> +			cpr_hmss_redundant: hmss-redundant@24f {
> +				reg = <0x24f 0x1>;
> +				bits = <5 3>;
> +			};
> +
> +			cpr_hmss_aging_quot_diff: hmss-aging-quot-diff@221 {
> +				reg = <0x221 0x2>;
> +				bits = <6 6>;

This will need some sorting

Konrad
