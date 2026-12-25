Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222639;
	b=Is9TGhRmfIVSdfdFN/kS1HPKZ/zhI43KEsVZ2zskROHmN7vvpzYAhGzwpXL4S6ekPhWr
	 uXhAY8uPxQ0txkap0uYfrmnQ2XDUN+42NMeC1d1fquWjxGqO8E+XDSjCvexnnhaoQDORG
	 ugTVHfDDfKjbDcnjKj0Pdj+Rye8X1ZTQ9Zp02JIIJrVUltVLB1vZy0xUdT+fPUg6H3dNr
	 1erYG/H6bBJNtXnUWX5drPru/eo1iVkXopzOamBx6JGkcPhWgWwElBQn4BFAwO/5Z/Kjx
	 rZtJSa1xhdrkF/0oaZKHFCvl9KcTgRfJFpUebHO+NHlr84EKFrtWuhOfflH/M1GyjBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
	b=VkKbTxYT3WFMNhPpkmoLUZjIyBboxPSRSTyF1tyhlMG/dWjiZe0+MNHs8y/5zta5PiwN
	 uH/k//LO/Qs2coOKA31MgW9HnKGEwPrGL7NhPMA/TzDcO+qHcWuK2OKKJg2skuJjDRbJq
	 U0xS2XpKfbjoNMGzQ2mv5fOu0aSfOqTQBW3mhV1W/cTSW5/3+q1Y8fsTd/rv7j1wigXM+
	 EYOhCfdhB5FoANstN0f/RG1yBRxUMdwgPmSu+oan/zXXLj3DBKJgG4rqUrw22obI1a2mm
	 8dk7X3riTvU5ZbE0PHQtWYxIzm90PX5Fq4mAoopfZ9wyHKGcUEwA5eMC3SYDC5HZkEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bUXGkbjk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kO9xZoJo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E61606A323
	for <mfd@lists.linux.dev>; Fri, 25 Dec 2026 18:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E61606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bUXGkbjk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kO9xZoJo
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1DCC4118076
	for <mfd@lists.linux.dev>; Fri, 25 Dec 2026 18:17:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=fpdU6S6PJOEkYJGlSH9laCbO
	vYCWOt16RLRxlhAY3FI=; b=bUXGkbjk9e6GxZZPD7jncb+i61poekiUWnhokTD/
	jo/Z8E3mFVK10h4HiUkTVjTmZ2ZhOZ2BQ0nR/8nq5CI/x4u0Ml3UoExxs0FmcvAt
	IuWaWnb1aNqRUYXk3d5CrMWdzrt00Tsms/jjwS1bcNYieeN8ncUGYVQNWOeY6tJd
	XWReUwAHyNwkHwPJCpXHXsELD+0GOksiTa1A1IKJdWlSjPf7CFxOde8eX6EPPPRQ
	JglVPEAvSVELY50fzVVKKlKIQpMTFBVVowToGkOkx0CEE9YbRLnnyIItOrWurkGS
	o0YtUhz9MWPChQw5CGPBySv+ESw8ti64s69JJShsc1jemg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsbuga2je-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 25 Dec 2026 18:17:17 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9531089004bso750577785a.0
        for <mfd@lists.linux.dev>; Fri, 25 Dec 2026 10:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798222637; x=1798827437; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
        b=kO9xZoJo+ODnRwDK70G3ScB2Y9DU5CGfEqvSQNBBp9rQf3wrADPWSCQWURf7pC+j/2
         VKEV4NbpPIlzm83rux/tRMqRLlUWlFCJf+8AUhlzpPSUxzyTx3fn4nYv8c6+BT93xJbk
         Y22Qlq4GGtRY0WQNFf+UkIxbO/jMPwjRwRlAOBcP3aSa7QM+/mRJclqxs3K1QbfAw9rK
         og03Onlaz0IVdZg8cY0ptZ1wxrCOi1qLta59tOxzbqojH/l30AvPYJ0b/ogj4YoUxi8E
         V3hkPvY39zcOczBBi3CwqOz/1JwRhs4UvbwCLiTxI1Y9wQVl87lsfTmuQjUTpiCiv8j1
         QBfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222637; x=1798827437;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
        b=YV20rlbq0pR/UiFAOafASMyFJbiduPiWd1zjGCgZ4Gw2GCtcDlgIvX+ya/itI7B1ZR
         3sqPU2Blh4+OrJ09cBEJgHhbpzq9iJo7p96u864flLe/hBMHoO/fbWaJMWbeJZfYwWSX
         QEb45eZfuxF+agTqB7s8y5Iil304NKhWU/H5Y5EQubIRfyHikujVqPFznSTePH5/Yahk
         LQok87Xo5NSq1+AT57axojswhQcph8Vvj3pgfkA+ns+k2aRHEROXIjO48xwl8tg5gLpF
         o5P1rIzgBg9wWERn4bJqVD/70FN5ViZ9b8cArVo6hQKbGU82d0dGR5vys6fZ9ACV5+Rc
         xi8g==
X-Forwarded-Encrypted: i=1; AL+hErEqQqnCO8qR2RclXnrQcibfXdssFsZ5KsLZJvju0OOtuwQ3R93M/zmhVzBxQJ0hIxyx45E=@lists.linux.dev
X-Gm-Message-State: AB4q+uHRkq27NmzFlc2TGgPmMgUhCu6aTn0LeBnNUIC+HpnS0WJPQWxB
	5A6KnVqzQ6Rn/xJ0H2cFkCzYnYnf8Y0iLkQOxGfEj2LC7T9vIydzQBv3S3OLd7v9anfPhezt6P+
	9yYdM54eKQSm6KPc77Rx2DoHa23tPSVVjzPTuDe4BhTzuEvYSeGkKFCM=
X-Gm-Gg: AZFdTZcoqQkWUcmzObTSz+pxCw+kFF+ffujIYRhdjEp7+8ReXgp3kREKJPA1tvDJtLd
	lDaETSmevdMcDkKP8ErWEfMCObErkeOKTP7dvBYBFu7HcPRNrPgQY9eJ4a7VSB1QnaBOZP9mlKx
	/71maTtSPV4HjWAcmJIUVdDEfy051eJbG+0kbLxZy8Hj0HiaxN7pIxdGfskW/t7G5Myk9ZABlrj
	g1ODnZvx4ITjt955OXqtgLCn+uv5wqjzoKnhDYHYTImshtLirDe2XlIWK7OtYUBSQi+KSKOhmCU
	qJU8EYRklq8yyTXQrf/aRj9Fya+vS2OYYmBdaYJvGXrgt/JfrzEJ+4dMs3F1c82f/OsV49eP3qQ
	h61UNN/pGIaGfn5/cMfvukD5tN1fppdPxeCmuI8QmD2G9vf3tC8TUC6ZFjZdQcGNQ3fWoNHOdNf
	JX7NBwdVpwkW6ndCGMu7WKfvt+pgJnKUdWAFh/oWzRhblmbillrTBV/+x3bwm6Zt54Uy+wrlzw
X-Received: by 2002:a05:620a:29c8:b0:954:e801:d441 with SMTP id af79cd13be357-955a32ce4f5mr2343813885a.44.1798222636927;
        Fri, 25 Dec 2026 10:17:16 -0800 (PST)
X-Received: by 2002:a05:620a:29c8:b0:954:e801:d441 with SMTP id af79cd13be357-955a32ce4f5mr2343810185a.44.1798222636480;
        Fri, 25 Dec 2026 10:17:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5af6b5226sm1930836e87.4.2026.12.25.10.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:17:14 -0800 (PST)
Date: Fri, 25 Dec 2026 20:17:12 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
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
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
Message-ID: <wlxorady6gxruwvfnbxw4qosoyuaphnjbyaprl5gtxskgsfazh@gfwiiorcj37b>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
X-Proofpoint-GUID: LScaGHAxZPjp3jnI20kZeCT9vh1nL2Wh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX049TYYNFDARk
 fnVsFczYcRr5vWyDWj6OSG1uTOPmk60WGlSFBiNLrMufFbrjsGJ6/7QDnnZI+Idci3AOAv/s2mk
 66RTqKu+lg/oKeS9+3r+8OXSuFpoeiSHA5R2XmsjTLundGoo7UginmISkMqEx3PogLRIJ7lQ4Nd
 qHomuFQH31z6KGts+ucqAnwpEjAJ7NNENCPne6h7VPE8VQCKZnUYHCcj3GIzOXSQgbVlwKZBz/B
 +G+IxFZUhM7d8OlfXw6muPGO3EB5Zpjj5XBStlM+xQAbxC8Kl+ikUTqZirpckxfoPmtuk7ZgLjo
 uMrhrqn+aWetn/Dx5y4pIVEkFFvODGV3WkM3J74g1Nwue/VNjiw6LcDqt0ZzUcix5wubMvDllQ1
 N87xndCDRhmRTBo/bHGaKrR3ZKdvrz2rDQ1EnbsfBNFb7IF1DSf2J9bRg+b+hg/W9Hwq6mXnYxW
 rsMuZ6XAoJTKbJ3pW4Q==
X-Authority-Analysis: v=2.4 cv=Yq+a1IYX c=1 sm=1 tr=0 ts=6b2eb32d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=XvO8aFJbgqLWlLhfcPgA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX54CjQxRGIscm
 afmz3UH2l981C7Swbds5hSpzECfL0uplUIbiDuXQ0/w7k4w7jA0tqlEhAaKV3EfSa+wp1oL8Lcb
 LOG1NBz1G7RUNk9RcrNXgkgr+Gg6UzA=
X-Proofpoint-ORIG-GUID: LScaGHAxZPjp3jnI20kZeCT9vh1nL2Wh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250072

On Mon, Dec 21, 2026 at 10:21:07AM +0100, Konrad Dybcio wrote:
> On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > 
> > The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> > but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> > corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> > scales the rail, the top corner can ask for more than the regulator
> > allows.
> > 
> > Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> This belongs in pro.dtsi instead

SG is another name for pro. I'll check if it should be squashed.

-- 
With best wishes
Dmitry
