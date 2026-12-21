Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844924;
	b=B24E51Uk7CZDlS9QX6pf1dxVW5rSTkcgC3to93a8LBoofYHTr1oSXVA6X6dmhOZvur9C
	 45bc9t8y939atttWAVq0BxkUdjuNUsgNhVEToTRQneA6DWcUjaN2kt1g8iqKpV9lo9mP7
	 1sF8ucoGd2NpnFSjDAGTD91O/LNXhsjzqUU8sRdK62Jc4Nb+yxO2S/i3VCzWs+4BukcZ7
	 ASmbVTEirpf8xUWcGIH4hc6z/4EuZr+KqfcJ5RLh0Vl+fkxt9pVOlBzfFIu6Oa5n69l+d
	 rYX88vQHMDNLR59Z5YdN8XhnHT224OHHxfBDr773dcXkrJVfniEZwjoVONsAGNThoag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844924;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=;
	b=kwGwrFc1Y+rGtp1F8eXHw7t20FGinnXQuf/h2qfxlItbSqUdc2V4X/sZ1FCh9nKy8QmJ
	 gRKB/MTqrpGPCegWXtHkP6nKppU7AX3bo7u9fJd1OQsZjOGarQZH1J8vZ64lix2GnPzms
	 Aj3cNuUghbj1g7ucrz0MaNA00XbFk77nZITZfEg+r16p+1HF/8w9o7xtcmkLdUDb77kNX
	 NtmgoT4K4GHloukjljWIbXkCzme6rf0IyL68ugjUticdcgJYBODx6euN5GG+A/cNSPAuX
	 EhNn9N6OOTVUCuB0iz/W7sbHLH4CwENAd+bY1udiXbCFpn5O41sD8SBbjHq4aopp3qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=asDHlzJm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LrsaHhQH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827F0606A335
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827F0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=asDHlzJm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LrsaHhQH
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL8jwCe911500
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:22:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=; b=asDHlzJmjCJU7HCF
	SgQaJ49ulb0zeeWaRtu4I3SMtUoHNB3qarlquvvLFwXHUH7MpTsmbDIWMmjfOv++
	HJ6bWEkW8TuxKq25JCch4z1vlhxm8FK2ESmdsW/asP+D+NxiLNzeNSNWWjre72Af
	pbwyfQA3LeckfjHBpdrMpn2X8hG9UZWp4Cz81ptWV5DtzS1C2beYj71hFyNLfadb
	Rqqux6hsd6ysoRiu8meLi0EBN1EAUiYFSsvYLisK9Ot+16Q5fWO+ZlO0Apu2VXYK
	UPn1D0FZwgym1HRxdwdCVxRI19qeFfTVdBjxVMwIV78efsKsZiXtMJHxERSWXlj4
	yE7xdA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx84kp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:22:03 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94cb06009daso101866185a.1
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 01:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844923; x=1798449723; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=;
        b=LrsaHhQHHh+oWaDCd60KB3kaqni15MEJQkTGew65tVu4spaDbO6yVazd5wFBz9pxPU
         JJ7T3BHfjrQiDyuFSLpl+w+wSG6otp8qsC+FK/IBZ/m21b2wB3u9XdfJMXOiCOl5rLj5
         HVbJF/lfpaHpqJLV3nZEyDor3hGX2e9GX54zOwjjwVELfW2JG8pIpPz+RJt4DxPRiNyn
         cL+OxeDQ3bqcLcHknKLyFr3TOF9T4Uhx3xcQAsduPSOqfTb7042+AdccXgCc/iLuOiSa
         UVE8X0jw7/FUfM3HjGjkwoZ6invlEi6KNqY4AHMUxzXkWAYp6lCtFh7Xj+TTQdS5j+sJ
         fAnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844923; x=1798449723;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=;
        b=g1IWeNoh80fCgdcy7vUwQHWEB8TYGzn9zaVmozmA1GVh/TvnHkWOFtw1FyC6PrFCW2
         oMV92Ngccy8soSONP+kBJhNE8muglkku75lskkaY8EksP0gn4x+WlGdGKm1YhOKbX9QW
         oX2WEDo311yeqZ3hDWDBcI9QxfVLNJG3WSb8wPXVBdkm8547yXMjJjvJW///mvY9Lejt
         ghrR6H3jYYd8PBaVFxKgd5Dx1zPSZkZtNmO7wPrRwpbAwS4IywqKvLpx1JT2C7EUf0sN
         Vel5dzH/V/3toLUGkW81igRt2YZ7LkDk62nq2+WycrcEzlpFYJqbxX2AitI+RSIpOwah
         qxdQ==
X-Forwarded-Encrypted: i=1; AL+hErE3I2YzM5njujHcn5FXtvBKTjzkEK3LPbuj/rC3TNXKCssO7LqREFqG3ahc2tBvy/l16wo=@lists.linux.dev
X-Gm-Message-State: AB4q+uHB2MGhbjzI2JWhN8/pm+KcHOCQbSY5q2ErG9PruegZmDGbvOYG
	YXbOukW5ToBjif4c/v72THK3D4LgfeeoBoF4B342j+OU03LLRM9fwpLJyR+WnOfQR3lk6RYsCQU
	oCzsjwqvt1LK9lM9yliTzlnxr9QSoIPVs5GFsognHMoy55rtia9Aw+Qo=
X-Gm-Gg: AZFdTZfCpgt+a7h7Q6YWy1WicyljgRoFJIyuhVmlj8tvtnVsbF5W+ylqz3rN3EPtmNn
	1N6N8yTQsRfXUYXtjWYnben4SJnyjo72pGznwgld1SwuJ3x5r5KuFLgIKhde4R8RKGva+2rT0xR
	FknXy0HanO2CJu5PM5yOMj0cGV8jDWsauPkesKjXhKpqm5Q8J/Sh6PHIGfbc7Yacl2uSCjlw9l9
	q0kyxK76tFN8okQrHS0yPd6HUDviJqxGgkBsHiyFGPoq3lGa3ANc9yqx5zIioTlYQpm1BUAl6r6
	o8IPSEj7MBysz5CqmBJlKr0qltpfMz+nsE09NU/Cl5P1P4kum5a3en5Er2dIQ4AYFcrer5l4qod
	fN/wRbuoY2gdvZjVJbk/901uF0uEvMqn6XRbWOl60KER1uXQKMHPhNTFU6ve/MTNRw8ynaaOEy+
	KVYkdI1w==
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr4347821cf.5.1797844922878;
        Mon, 21 Dec 2026 01:22:02 -0800 (PST)
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr4347111cf.5.1797844922312;
        Mon, 21 Dec 2026 01:22:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637574sm152049366b.60.2026.12.21.01.21.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:22:01 -0800 (PST)
Message-ID: <09265fe8-21ff-42b5-94c6-bf0e001d1a5a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:21:54 +0100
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
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXykD18oaSHbII
 FFvydlYq0U2snRb8otZTH2W90viCovvwf6G1TglfCWruyS2k+8hQdPgD+0O0N1bO2vsToGBb13i
 vXYHWKeVLyqFV7gNMdo/cGXx1BoSdR4=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28efbb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=fZODfC4NkjE_dla0KLIA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: K654DNF6V6NcZckjF1dwEImks9LB9wE_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX5Ij/pUqi6PT2
 TNRt+NPYUKlwHAY+yF6gaW930B7/H44I2OU/y9CZDySuZ+TAS5wEsEb8mEwVLd2WIbWfMqFhqrY
 gkD+hp3ex/Bgh3qOirkDNlxVA2YwiwFlXHR9mZ3tfRAq9RMCeb/3Qm0xjqc/SNOUVUHV/8CF4ZL
 zJgId5s0T0PVPEMoWfSB/2Cblfq9EocwtXMPwJ77tPQuA0Y3qol0Quf8a7l47GPgv6cugl7gqsS
 WNWROk5FepUh9q8EO0wgh/TjYQXkT5wIyv+2dE6bemD2ITYghaG1vlr7aNKvhXK1MIMZZNaZTIx
 bWZF8mybU6EyH/6+VrD1hiIuCHEZr51rK41jultT502ERm8G5Xy1b9+GWq9FjHoQK/SBrTF0uBy
 T2tNrwerPcaENfv+bhAO499vQu5zmjL3Hffb8P5IuYm24OXd8T4DdwvV7f2Og1zX7Qv4MePQJoK
 1w1Nxp6k/wCjFkpuU+A==
X-Proofpoint-ORIG-GUID: K654DNF6V6NcZckjF1dwEImks9LB9wE_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/21/26 10:21 AM, Konrad Dybcio wrote:
> On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
>> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>
>> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
>> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
>> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
>> scales the rail, the top corner can ask for more than the regulator
>> allows.
>>
>> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
>>
>> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>> ---
> 
> This belongs in pro.dtsi instead

Oh hmm this is a spmi regulator.. perhaps we should just create
msm8996-pm8996.dtsi like with glymur..

Konrad
