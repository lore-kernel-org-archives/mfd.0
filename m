Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845441;
	b=zOcFhrtSrux/++xFOtFV3ZG4uqJomcNyVfYiuyOJxlKOt96DOnk/kkbnaWLX2u745WkT
	 MZGtH+2Rb3N+wSpGI+IFymvoNCHWxDPNbFp93nnBSES9MMj5E4QCpe4mVBRkSiZb+YjhK
	 wvZBODP3et4I4+mB1cWz7GrHi4QFhMyvZBcpU6KLOPHVnnkfHXopaW07/nlwpkiT8cMdf
	 1x26ImJfDX4cUm9E1j/WNXaljeJD+a30nMpXDpsxHlv01KUxY1povnda5ZxFid3YHJ/iX
	 oRqPkQ4YeOD8nerGgGqDVLjrGA6DRP/jYRPfqvhUOOo5xrDL2+VXg9U0fdGxJTFgjQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845441;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
	b=uoNJ4BQnOhpPzmwOK+P+sK1kcOBQEFSxai99nzQfU3EHx2Bw3quURJbcUREVr4Co0nvO
	 FpbNr+kQSkjErCViza+TGtlYjQ45mQIj+YgOS5js66M0+7CwE82Ocmn2kGGegSmU4VEpL
	 w5HcF37Wwj4AkyQM1TXdof7XVxo/5Hw51FhnxAE8li1zABKopmRn6SmY9R90TPUScxEGF
	 wJWynhs9RnP6m9s9uFEoSfgdmmFsnwNBLqHCZPSORAULRrQ4rOpCGpszkLjtEPdMlis/O
	 Ic4WUhu4pRCoIIsPWLm0M8AT7YFpkbPkmasFz8afqB15Tpvn7gXyPT0Ydc6r0r2pDiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dgu35qfy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SgioM3u1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E691B606A335
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E691B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dgu35qfy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SgioM3u1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL978TX1559189
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:30:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=; b=Dgu35qfy7ttNDoNJ
	i4SwIkC4gLCSdJby3AzNgVrMzYQ+Es82uVRFpGFiO1/i3b7eVRujneCuK6m0I1SM
	+0KBfmJJsI/fxXZ2AcMcqASyZsFvcGk+YBjfsknvsYOw0Ii+bKZUSLU+SMqB1nYl
	oGJzlh3uLU7RGUtY/LN9zlZH7DHqFgq7ghdsXokAtX6G84oXWRmvn2FwiEq+rBkb
	Nsgw4Xkd5eqwZxLZTfDJp9cAjlvdARryaM21frtBAWSfK296xPKWvycsrFzl+qKu
	AIZ72Q6kCf4qcEm39vVCdaU1V10GHTQ7AkmHu8DWuho+Pb+dBNeHVIoh+lSPF5Cb
	DaoTpA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xg2ts-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:30:38 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9550c070f4cso3553285a.1
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 01:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845438; x=1798450238; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
        b=SgioM3u1H7qyZrlfYVzlOmc9AFsIdLl+GxRFmm2nzofThyWOtMMYzQP/sfcq5mP4bb
         +sWQYbVEdk1i5atZgsKUUd73IQFRzCiWHQxCaRtMuA/D8xGUcSyd0pFMrZcrCfoBpyp9
         ieGuHjAGTQrbg7pl1yEn7/5+IjoHBsHMN0FZHhhmmJRwBDaxmCgYrfe9aMurNiu7Duwa
         r32Pz0gb81AxC0LSVDzJfTKX35x9h3sJBKy/vg465xE6wp3+fFO20Cv6+dJB7oxvyFc6
         Mz5Brp1cySLZzgtgZCJWCh7SNXcU05AIsglZNXxMM9gz3DTz+WTi/WEltbHP3syb8boI
         OLuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845438; x=1798450238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
        b=EeLZ1cp0HLVQR7pkM9LbGz5zdxUfgLlsixsPQ0DCR+nZPBLD+YXvWGcJfSqbSaKvvT
         3D5CpdbaW5gz/nTC2tOVgtTgdv1TAwJg6FlkWRyAAFpzJPIwuoeESRo4U5OxPdFEpylm
         xPUyMPHS+Oq7XbiQcLcVWdoQoapyb70IDs4kfKHpAsIOsFuALTr2hKxQjho3gA/HzrVw
         S2ltTHACCcvHqSRKTXHgCnBbnR9LcH0eX1a3T3Wm5w58mhcLMxhYv/EsT49RAeDL0sHK
         KLb2sb8X8vUMbAFkdz4QHmRXTRrZz74k0ylJBlkCMbfXJshfZ353xqHbsz2f/Q9bO6C7
         Sf0w==
X-Forwarded-Encrypted: i=1; AL+hErF6ZTYI+MuILb21iG01p7GwTpHIeNgObiain2gDyFur1/xkyju73GRup1tAx1YG2v5Fnrg=@lists.linux.dev
X-Gm-Message-State: AB4q+uHQZNVrEzJ5oRJeMofCFo5HZ4FyWekuuAn0OeZ4LdcNlkfqZL1O
	Ui/owPL9ZB13UYmJePMZVNjMpgqpvQETFttZwL7iRPeCY58fmfW2+nqfcADx9XlRTukzznU/+x6
	bdVJLxa2fEage9xgnncZ7ocJj8a9rGikGMNu1k7dhC+xIiiJLaOIvHyc=
X-Gm-Gg: AZFdTZe6BdP7GLNO2Lz9HisMuTkXVnAe09uSxXmYhWFiDENRfWhzMrcNSd5KWStwBZX
	R+NQace90bcca99Lx4E8OU4+eLUQRtni+Oglmfvu4FIVr63L0A1sjZQ2OYcvwEVBY4lw7R42ee9
	xlPzDgLrEEadduBntqvTykljqYab9heyDdtzXLyy5W5IwXRpUJhcOpEZmaozXG5ADZYhcZqnNdR
	e4FvWnX7nbLAg89pvbkOUPOSSIDf8BKlM/WAvK0CiASs8rVSip/Ii3YFO3GepSpzbNmN1dKN3MO
	lWtKw+TwWfbvYnBIWHx4hhn5Rw4mMZMsR6FRMvJCM3azEIJupgvKwU/EVNWYk0ChZYge3zxk1ly
	WCdBYJP5q3i3lSaaGVWUbxfopmPoU5k48WoypxMoPVnhKxPnxcx1mTi4e9MLk1Vd7VgUWMJS5GM
	41q0yO+g==
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5606a3cb5e3mr148600101cf.0.1797845438075;
        Mon, 21 Dec 2026 01:30:38 -0800 (PST)
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5606a3cb5e3mr148599411cf.0.1797845437401;
        Mon, 21 Dec 2026 01:30:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca64dsm157774266b.15.2026.12.21.01.30.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:30:36 -0800 (PST)
Message-ID: <c0919ae2-934f-4463-b11e-19135b4b2a0f@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:30:32 +0100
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
Subject: Re: [PATCH v16 67/70] arm64: dts: qcom: sdm630: add the L2 SAWs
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
 <20261219-cpr3-gfx-v16-67-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-67-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b28f1be cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=ve0KNXPnF9S20QlUtVcA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: H7ZKdlWbR6OLb1ODZfqnyz0WazkSE891
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXzfGgPgqT78ij
 qC2tj6MZOxOecEd3tT1curlG2RtnlBoIKxG/axyAe6SMf/jiqen2fkAJFByP6N+LxZ7L0FYUKbI
 TjDnF4rOTCpP3RfSvNaADtUr94tlRCFXw5jylGlRN0BJycn+x1CipTq3I6xCpBhLVWLiNaz6mmO
 wwMi5pP+kabHm0O+UV5QC7qcXWoRsxYiVxqSfF9GvjBJ7NAXKfXRImMSMEYWMA5qMW+tkT21Peq
 3Df/3BOul65CwsoB2lYZLZHCK4wrY9zHTTMfL4TawnEI8YToZ8MDr6O+r/1dLhwfyObhqRprxC4
 85GROYTIJrvfOd+NFURiFyrB5UpvWdsCTUHBz+ycAXQcv+Tr+lxhJLPyxUNArKHDgqAdivHjDoq
 SRGjYgO+kTa3qHJ8r4aFB7WAJr5nbPqKVBuiE/H2t95lsRZYxpCxRkvSBRIUpj7yxpJKTID00U2
 QTGoU0aWvpGoecqqvmg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX8P6cQ8/XiWH9
 9mCFjFAWpeBntMCUelMa8oI7nLmRrZ7eTT1gDlJvhuKkaktLYSwA6NUUKaFoYRECua5fQFZCRVx
 pZS5F7mQiyCyqKEp00tdP9J3RdLciZQ=
X-Proofpoint-GUID: H7ZKdlWbR6OLb1ODZfqnyz0WazkSE891
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The OSM drives the cluster voltage through the L2 SAWs, which have to be
> configured for AVS. Without them programmed, the clusters never leave
> 300 MHz once the OSM is enabled.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
