Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844879;
	b=lzbr1NuEomK1sVzP86WtDwg7vqoh2HP3D4UG20EQ2vIVLTIWlbbSA7fILBp7WPqZnW7W
	 n7CPLr/+bhBHwhmMsunCyme+jvPADeGaq+FQzdMvVl9N3t2bU4uPlXVO2YyKmFeYo9a1n
	 8jP4B4UWjEJ6Ei7poKoO+qS/tqnyObhz5IPjnO1w3ds7BzNEhOOT4Uu8JHBknrr4nrkLJ
	 /h/noCk17v6DZNGDVvJZ/2HKTR3HeGoJcPZ/adrJ8YMHPgkoYSCiCd76JGTW6UahCy4H0
	 nTbYur4SeNihGtXGXriEgSdtjBTrqQM8n3Mu96vhf1v0fQVXIoYIp2srF3UxRlh77lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844879;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
	b=Z+o4hRsTbvTYoccSe40Sc2a2GF8prWzOCgmpRs4MhBruI7gPo9apyAHYd4sOafly2URg
	 NfDwNVFJoFxDsScYOipxtd9GwoJTOaqUNxQfdS0TzKtUP8tLOrfaR8Fh8rdZ3LJeRjdUm
	 RhOeiNxxfcL25/g8ogebv+eT43Ku6wOLa7+IN4sCJz3BwiDCRwYcOSKFiwkfGcaNa1BuY
	 PenMpxmWvlR9ovW6ohRsdakTr+VLr/ZxpC263vCrCp893VdXPSAvi9/2eqcqhVJYX86K7
	 hptjie8CNh/bGWb6gvGi44Um3BwKRfM3pU5Hy0rIVj5aj5FKjBpOuu4ptsqdb31VAvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IC3qfmLs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O3jhgKz2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC336606A338
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC336606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IC3qfmLs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O3jhgKz2
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pj7Z1847304
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:21:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=; b=IC3qfmLsEzJ9thK2
	4Zg6m4AmAYihYx/ddHc9NJW1yVKx41Wi9vjWZ8uCY4jzJrZ8ItX04F5CdOwNnPMi
	d1zx8Hx/ctKszBvvCwwcNVgLjPbNOS2qQdi6ncCqt/eldngY6K/n424UCHSvzRih
	xoIwoevTurb1N32s3Dk64VJtYwHxvqWuoXqG7FbBo25f8z+3QYqB52DVinQuzIoN
	uCDfby3uZUgM3oIrOkLCaZrRuCz+ZkxV6KdoiRvOC7zIhBh8qFI4OAf46vM9+YgR
	TrdrhSo2+I7zCcjADQrDgw7Ypg4E2cjgR/cOrB7BW1xIbl2NCXFtUl7ACmHWW8Ku
	nObXYg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8jd4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:21:18 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5608667b2e2so706301cf.1
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 01:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844877; x=1798449677; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
        b=O3jhgKz2T+jTiHtX4vJklmF0x5uNDKt0FdtvuYJcKiF+rvBy5pGNf2lmAcEDAZp8XV
         8WuUSledHgWkXjJSTuRPsdeBGejqrOB+tWcIHkJYR/RYVgXB+2v8VsrUBN/bWW5EhG2p
         cKqMOtmNvMl/NTpWbwVYlVnU6RPQlr5iFG5c+TFpHfROKQSAPPipFx6FtLlXcHUcKHNX
         eNuuwrt4lImdIgfKOx15FSSbgUi7zRRC468mXBTJVm93Z2Pbatgy1xMrotLEbCzI61QD
         uGdjbTvx21XeHTQrkqlzpL2ieUwpzUxxwlZ6CCIu5MT9uwynx1g4u/+jyKmGeYErUmfO
         u4Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844877; x=1798449677;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
        b=pnbL2I3ikNHuKjAAJfRdF5M6jkUaRGgB6LZY40rO6+joAtjLRH9421req5ffn0TeUN
         kD4ER8pEsQUfYOi+udNSO4MEfbrvQtx4Q5M7HoWow9X/5a3nN6QZgWXhCblh5p3i7C5r
         /Aie49FkGiZeadTS3nX4xfuo+mUyeV4Kbil618IKLW5ZFEGqZc4jqWlqnvwxaVlz/Xru
         JvdlxVVKKqJmZZYnxU/iHAfDJ5lkwZYTVVVI4GAeAOpq3xXQ0Pm+37rTZ0a/VHqRcF6f
         RQJtbx14CIL9JfDSSHkVEvotwTE0c5kgv1Kci1fh+iHGZJRVeTIYL9N6sjrnO67x/2mF
         BenQ==
X-Forwarded-Encrypted: i=1; AL+hErH6p7SQ+IFgTHrXf9yH92liVs4yuBFHECuVMIUwO4C8l78gMo9UIx8UKmtaMorkt1sKkTY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHtXz5eUkkY6A74ZWS+156TKr2NmT2Wq9rC9GIsFHF/3SuV692Z
	qVzxm7Q/0A/ynyXtqgoAWcekLJoR/NnNVnu/vGiuFG+BtG+zY/Gi9PN9eXHRwWcDDvu6zlKLMRD
	/357sHkBiPLAck1oOR8szVcXOtXgPVePu6rOPwXLGDN/oGxD/Cob6NB0=
X-Gm-Gg: AZFdTZdVgrEB/kyiGDtA/XU6S4mRGWfxp2wz4jdvmSkINrZyLdEnXL3tmY8zz5P8JJ4
	mRVsFqDRAZa+1J/SGfEkGiABDV+W7IY0yizb3Rp6WvJpFPPeuaYRqEUUbQKbiYQNXI2DxGw00s3
	ESTUFa4/xGN+gbUuqg/PJW/WTggHxgY9l3jWYhP3IGIqbJsuLORlUSplY21TPtbKM5vQneVlQds
	92ITGTbb8BET2PXfUYILmSyPyJcAg78akrunASbVe6IMC1iVPkqQ/53icTGGtdq884+hAL+k2M5
	2g2/8Ahsc6dongqX4vkQoe3Uusdts0izPJgq99MyTDplizcz6WQVqL3l0Nq3Do2uuXKoH+m2IjZ
	6v093RD50U6Tc6N0ChDkwUD1DVa7enx9pVMP8Oj9KqjNoSBA90Oos9aoeYsGA+GTPxfHsWWCGf1
	sUxa21Pw==
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123768871cf.0.1797844877150;
        Mon, 21 Dec 2026 01:21:17 -0800 (PST)
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123768581cf.0.1797844876679;
        Mon, 21 Dec 2026 01:21:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm820365a12.25.2026.12.21.01.21.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:21:14 -0800 (PST)
Message-ID: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:21:07 +0100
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
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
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
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX/8L3fY6AKfta
 Iz9vQykdTLlVsKQ6OEVhdLtjArvMdlJ0XaC/ax+KpO35OCkn0NTa0AJqkS/cewtziSkzWpuo9xn
 HslbljlaAs5VjMOSMYBY8xfs7XwJk2w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX0LgUuRek1yEg
 uZJoAExYhS3/FMBOlXaiOVrx0midreBv8ESUK+FgfkmVVcgOxHJUdMMTLRB5jo4bJw6bpFq7glL
 YzTq32rDTjLfa02eTFcxGbG/TRQ+zjScqch7KhKzYBvX5V1Fw9SeawmLQGFVJTHsh+WwbttWw9g
 nc/1H79CKKNg9XbtbKY9NKXx9+kOQ1/J6Dx2n+bHT+rDB9WSQZvhj6aOCzechKk6LNUfgTA7NzM
 86ARI/CWSm9A3OMGzpjJSqZ/6wVGY4qhHSjgYLPqNA39RFJ66OAX4pXHMOwd9HlqnhOvCBoWbTH
 3X8oMjk7Lx3pglFdoiM6/U4Mo7QQPymCrj7buGskGoGPFbfWZglk4xF7Ps6TUCcAZKzkkeY1mF8
 HvE48/yRy253tDLjmUEcGysCa1BrsbDVBD/77WR1Mi24pedp2SKkWpFzd4qVnhAiFmtLJED/TnL
 VpRilYdTG7SBFzhcgwQ==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28ef8e cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=WDuCb9DdE7Rc0gkkoWoA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 4RzvAFIaPTCvApVeuXbE8Hz9MHFeIVqW
X-Proofpoint-GUID: 4RzvAFIaPTCvApVeuXbE8Hz9MHFeIVqW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> scales the rail, the top corner can ask for more than the regulator
> allows.
> 
> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

This belongs in pro.dtsi instead

Konrad
