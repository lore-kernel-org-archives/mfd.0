Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843549;
	b=YXQ1Ea5Q0MqWsbSyQgcIwYEtUNtb5mDwgk1ctmuSaa6l68KEQjvbEZ2OnuWabn2kdIZo
	 f3SIRzSoKiVY02tP0m40stUPw/z6EB00+ek0ll1MWKC2o4TDVxRJoYpzgeepkVli9inWb
	 CXXzHH4c03GEn1XmMAHWFjaUBOq+gv62I44TIxyEvbHhjJyjyw9xUwy0RTZt/3HshEGUE
	 L0CJBrukupS4M4/NhB5BDxDnxevv51UmX3aJFrwmyvPcSzvVid2JOJe+c7PorEhwA1ndv
	 jGfmqdFFVcSeEK3wp5fGK6GTYFPSvVtoNxfcmHDqOPUNk80kJrsWWtg++3SuDef1y1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843549;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=;
	b=e9NioY10l4x2KO6X6fKTvoZYC+MR0IEoywWvQ8atk74JqcMrAH4kb659yOimuj2Tqj5T
	 2uN1lqOceFZ/RL7CP/9mkJziVPMXmG+jEOSK5U/J4SIX0KV6BaU9g9VqUJxBhXv+aHAiW
	 Uus5w2Gml3ujeLQc9ctfy9mNwZAnPy40+TgFtbTWn/6/MMkSUMod6zsTI3ApF9ew1NU6e
	 R2Uo9wWVydjqHjLSale64b1YiBeTfIvLE8VyrNpHJOhiPSTxt8DIDQIpcypxPckjNdpZJ
	 BM6ubjn7q+Sp4LgyZgaPShnPoWdCJnRz50wYpEYeP1f1FU3L5NNLQ3Bgx30qipY/hNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPjkkr9o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JmtePe6w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C932606A335
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 08:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C932606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPjkkr9o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JmtePe6w
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pgch530465
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 08:59:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=; b=lPjkkr9oXwsUZe8h
	B/KN8zU0tvpIRxF7umIbyzMP12q+hIczsnBSzTlD+1f3cENr83oCQKRfDvv+ngYV
	/RvXTWlCuiDfABXANwTy05QtQJVOqiPuvnlQqTCgq0xTmBnzAiG9/yLJwly+PVIk
	Zm2mkwUSBwMyI4ZVK6Xe1G6+0O/5PdD0kS0rwwkcgbgKvE8WYlN+6mwXgFxjheTb
	hHu+eLcE3UPGx/RNE9w7SYPStngsoZYKIoztrYruSxBDGMGqJadzzlK2AYxZl4sS
	85RhVfrbdhfJzwdFz9mxkemlifDplndE+hDLBFoGzk7dZ0kB6ZuHvJi0KECONNKH
	9mxFnQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rgf34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 08:59:08 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9247b059404so6313586d6.1
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 00:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797843547; x=1798448347; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=;
        b=JmtePe6w+33DtSc0v74pRdFigW92Xikh//6nQy6InnsfbWJizYAooFJ7HTtXto7xMH
         uFZcnUqv0D8cbjAXIUGkZ4bW9rvNjbI/IXMeP3yFNWR/0nKk7CV5VV8ychPSEQqApHP9
         Y6UZeBO0W7+Rzr78DSedeXamiNBJNm97sBCpazQt2pQJYEpcu3l8fDDoTKLhuJzc0PxM
         u0oManef/5GTTD9T2QffqULv8Y+ozD47XQRMdQIn8RhTUssJuxKoMI4qXHyuHlOJtzwC
         k80+yqmZ+3nDL3XCgjTS5h3Wpn6rzn+eAbihA6JoDW+u1tYg7m7PV3FEKPfpVKgtOImV
         RIuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843547; x=1798448347;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=;
        b=SIFKoVG3n6frHmG6PPsuJ2N/YUVQO1jZkwpfRP1dZmiSA78/F6Y5gZ9PQzrDZbQim4
         qo9QtfnIvzTkstUEh+OU09XAd49/0YBTuEIgmHndwAa7HPAW/O9CyrattdFv3bdpMcuA
         iBqiZ6VhwYo6n8NJjWrscmLrCxe2xR47uV4TU8MUWOd4MyfQrunZETEPsi2fKdJE3Hta
         3gtl+1jtjBfK+NbZzvaObepmFw1t+212I20Bk0ypEC4FNI0MiRklvbzlnZ8IoUvBOXmx
         eE8Wte9IF7QBdYsou0b5BXcZcHTwlfEjMm2xVd+gNyKw7Zp4YUhtFYzTD7Y3q33SkkpR
         hUoQ==
X-Forwarded-Encrypted: i=1; AL+hErGRws+yF+dXlS4JbNtMrCDJXBl+B9warZ4hbeo9OJs/pz1M83tSdDhaTShxzs75gB68fRo=@lists.linux.dev
X-Gm-Message-State: AB4q+uEfFV2JNy42US0maiFSNF0tzL7Wndbk52tS1qZ8w1ZRCaKTWE00
	Lm2xb8eLVrGxDngL87p4VzUNxGuRwlMauO7Gai0/favLUROw+Hx9XuvHDuEEn86mCT9oeicnQ15
	L5Nifppa7x5JsMu0KwxgO4jXtx8VwZvzyccgiVRZyOrjschTHlrjCnv4=
X-Gm-Gg: AZFdTZdNZgf/nZdJN+B5G50dGJ64uVU7kU28BXxXOmVS9RHSUxCXoIPOBbDPaFU3/jm
	eR2VruVnrOvKWD4NZY8N07iB2PC/eoniuYONTcYrd5GmrymHBTj8c54/TTbYwWOvBhfXLvkfnRi
	NLxADCPjMh0pDJjJJDpzOttrIiREDxcQIxC+RXFF4IoMdFApex5TuF1EFiPT33+6zAkSJO3Vw8C
	JrtTGtLjonq5N915Pk8kv1kSStooBXmcOzVAl7PAU2t0BJsZSPnOXDN6Gr6+Jn7oVq2lOGd63iU
	Ss1+ZV8Mf9BbBJuC6ryM2YjsDIPnvEH91XB4JKgul/08bTiZp7vy3c0IZ9cL6k05Mra6DkT5eNU
	bU4i4y1qIOxBDNd2idjm049ap1lyqNbCNBnQecnSiK7jpGK18dJsWKt1TavTRVRWdNmrZZ/rp5Z
	iPfxrv0A==
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr125171951cf.3.1797843547482;
        Mon, 21 Dec 2026 00:59:07 -0800 (PST)
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr125171301cf.3.1797843547006;
        Mon, 21 Dec 2026 00:59:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de26sm160027666b.77.2026.12.21.00.59.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:59:06 -0800 (PST)
Message-ID: <8843ed29-a5dc-4954-93e5-86ca96b6af42@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:59:00 +0100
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
Subject: Re: [PATCH v16 54/70] arm64: dts: qcom: msm8996-oneplus3t: use the
 MSM8996 Pro SoC description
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
 <20261219-cpr3-gfx-v16-54-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-54-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX02/bRtNerg+g
 0rw+wLW1KybpDiQphoaHj4odjPbt5qeTlAUOWIhSYUNN3uIvsKUuO2IPhxTbnANB1lF3vqW2wDA
 iPkJOUI3+WYi81mllE8CoyEkXn0LFPRhY+94TGUTyrbuvLqD4HEGlCxx45EXiI6LHD+G5uu06y8
 9PNjf0NaPj+VGWYzWSv/Rt1pOFooC0R6KQvM5XR94/eJ9F3Fo85/zbt8Y07Tw9iVh/NoRZrzP5R
 anXOmao1YNGOhQoCZrU0LV4sXD9mhiSX/R2w8X7Wz2cDBmSHVmPSkE29dmfL3ay0LTXKLqtDGcZ
 jPEAKSycRc7+wn/1RrefsgWrZe1GwYv2lOBohfjXJtG0P0Yb3dgEovh+RxkwsSFHmtbD7BnMeS2
 ErB6k8m+ehqo+QQ0QryU8KKG42I4iLy0BqB0/BipwMlBF+gpApqdAUbzcuwieZfnCr/r9SYQxmf
 9OXWJJj8SG3ZySfyoyg==
X-Proofpoint-GUID: hmax3EMRzmqlobknhl0oEw430VvUmGRi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX6jlkUonJrOl+
 JaoCIwS9TidYUslNUK+i/aiVWQz52qoRv/BHw6u1heUacQgxBj/RN+hGSJLKCikp0Xeh+wLN138
 eWCSpoxD3mus3GVsh+Q5YOS0wziKVCw=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28ea5c cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=9vQWrh8b_uGCweR4CpEA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: hmax3EMRzmqlobknhl0oEw430VvUmGRi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The OnePlus 3T has an MSM8996 Pro (MSM8996SG), but both OnePlus boards
> include msm8996.dtsi through the common file. On the SG SoC IDs
> qcom-cpufreq-nvmem puts the speed bin in bits 4-6 of the supported
> hardware mask, and no MSM8996 cluster OPP has those bits set, so the 3T
> ends up with no CPU OPPs at all. The non-Pro CBF, GPU and CPR tables
> are wrong for that silicon as well.
> 
> Include the SoC dtsi from the board files, as the Xiaomi boards do, and
> have the 3T use msm8996pro.dtsi with the matching compatible. The
> OnePlus 3 output is unchanged.
> 
> Fixes: 5a134c940cd3 ("arm64: dts: qcom: msm8996: add support for oneplus3(t)")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
