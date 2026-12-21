Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845115;
	b=Au72YdjM9Tesjgj6oRiSD7+ilscIKwz71kQfSYTXTHizz+siP39Eq3lCCzPiJR9BKRbl
	 MZWFzt6pCjTUx2fUaBCuzMe3qKmGTodcIXUVzjUNa+j1rDd8ksSSwZRgd1TW6KeFir7tV
	 yg8JpBq9IIhFLC3imFMvnSGobcuGXLS5xgOljTtQ1qARYzp9rf0VdXTjCOm7LsH31ua4U
	 Fi0zYT5FZGaajQ0R7tF/cEuniEXInkop0wrAJIhoi+GKuehBVjTx3BeqBYodnHPNMQ1Qi
	 iEcyq+PhxjpoteXtTNkxC8nK/6yya1CZkwiPlXFZd9ZefJ6wUahPFRIJZtrEZ5Uljbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845115;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=;
	b=cekVTLkV0Rk5S9LAKejckpcDBQvcHBDUUoDUI46bnJ5JgH3hf2EcjaANqSwge6gdGkPF
	 k90Vwp+CsjAyyZESUZpUCD1afhGzKCRMrPaWgjMX+CIU/DYEVZpP+UlJVLM5WzMXrz04a
	 Ou83SlUaEC6qcloPK9sGVaHLhWB5DzEq1axYfyA1HhtxPvt6mMgRyqU949o9zHqy7BdJI
	 aOwoilPrXyvxSm1mcWWbuvc/hblgjVzHlX4IBUL0nbvyCYgtySZoMrSE/TX5uUf58O8hv
	 0PkohNl1Nh+pDTP2vVH6mES1bHSibceRtnMUfRhe1H2AWiBk0Fce1N+V5T066lkMnGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQsLnjc6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KLCHdfEK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B20606A682
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5B20606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQsLnjc6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KLCHdfEK
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7p6QD2742443
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:25:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=; b=TQsLnjc6AUTW0MNl
	LMAshnuypUGChTAGod7MhMxrTnV2wbOcgnxnlw6T2elj/jBC4bHmP0onD4XcJ1Nh
	DJ3IMnlZWrG+ixZAoJhGd97xcJ1UoIIlL1tyXTAD2cmIZUcNU5AYU3Aja3x+1u0t
	dl5sE09K7khA0xWzgdJ61o0FqVtcypk2XokR7hapdEjYxbHaFH4du9wwpSgrEP1r
	jDNCJnRtsQzeaZUJJtSyXcZFJonLbzgjnpWzfZt0BUjQemyHw0x9vZ3docJc7dDu
	uYQmQTInuY3S261NIYqyKSR0Gd2cC8+3vCdlUzomtM066rwaGpVtNyNGjp00uOs4
	j/xH1w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188kc1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:25:13 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-560753501cdso2445361cf.0
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 01:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845113; x=1798449913; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=;
        b=KLCHdfEKv5KsEbzb43M+nsBjGnJlUI8jcdUttoFbCJqgxmlyK8LPvPxhxJeBcRM8Z/
         BxkQeG9AeCLhjj+g5vt8gude/BkCJmWy6HtSYj3prwJeLFbcmLt378TH4jx4j+kBp6il
         BJE98x0N7HnkMyoPgmPKi/itUkZS16MxORZ2qgD0uJVggYS3EY7IBaWU3ibo5UVPxvU1
         aLOGoqoTRjF/z/IkX7ri12aHuk9wjhiNBGM6edLwFtt9mWVXfCj9kJbUjNd6UtjnAKjh
         RNIIXkDSU7YNgzg4Yo/J4HqhW55j8VBjvh09v8bbLfkruCYQU1dIhLvLa62LB5lGoM7A
         PgQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845113; x=1798449913;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=;
        b=cJ2fnhgjo78/Z0Hp/Mc0ZDg8tmxkH3W4ifpopZXNXnwMWwtf9x2Er2wkVCFgCmqOpP
         a8VPyWkVxBGj2OmSXhlanv24q6EXvU4VFtqV/hAzre6/xnwd0g5M2u417d0D2c+ZOqVD
         UoUpFeUKqwNBJPIIXRA0D/qLzUxTFPi15VKWGHeKDJJX5yk12Yyb3oMByYx3iSJrH7Iy
         egZ2mSHP9lhjja4hsWdPLuvf3IcSvduwfNan1Ni6c75EAlscNhgbEwC3U++n8XjzzwRb
         bxv9WBupRcc9eUJlXulXKyvLneoLfsrtOGNxhy3fsxuqbjk2akzYGmnr8qkPgX5GVd0Q
         7Rfg==
X-Forwarded-Encrypted: i=1; AL+hErGaOSEz96E1gIsUmQPoUMuyLv9SWKf4xoYuZexbokjFH6dOWZCB9Et7hw2mJhvkv7zRKm4=@lists.linux.dev
X-Gm-Message-State: AB4q+uH6SUNK91lbSHvgt9LlKP8swZyABwso0epT+/zOqa8yxlqhkxL8
	S0u9NA1kAPtzdwR0xXLcXva40+reVQ+/SnsACv0i1y5Jc9GeHSwSXRaSa0PLVfp8UM/WbtBWGrS
	ob8d9iHfvNbeM2vsaZFsEjZLmGsv22tj7pDbx8Hwd93KNLS2FrfRdALY=
X-Gm-Gg: AZFdTZcMOqHU6PBdEc02UgvpRUcW4MtzPzn3GDSiezGdYSoq3RM+1bPoYMSsg9Ru5WS
	YmUUT4b6ZTyB8GAraIFWXd8g2Aw7NEur+gQp9Jpvvs/A2+31b+DzP5Q6KDdDuvZmFvKDFXZ+oQs
	XlXvycWn0OmYOKeKnT+1gCvCurjH3wDMsVvy+ySx1/w+z67TnEATJR/bvUY0G1KYtbY+rOFakMv
	g0SX13fmj9gkYBt1u15/VuZ12j060/2WtngCwdgfADSuf00gJ8ohJPhqeJ3qFLTLVrnCJElqdBo
	DIy58KTgFzIaX08NHZCkWUTbdDzn73OokIWTeB7ahH6vS2PbahYH1kttqkDDmPYQgfsDejkfMv1
	onYSBkxSIgNlcb4/azBc/UpCPukpejWwvYmp0KdgRd00JgdUj4meaYsVJGgy7JueIP2F1nszmgr
	fluy9SRw==
X-Received: by 2002:ac8:74d7:0:b0:560:7938:dd65 with SMTP id d75a77b69052e-5607938de3amr67165221cf.1.1797845112743;
        Mon, 21 Dec 2026 01:25:12 -0800 (PST)
X-Received: by 2002:ac8:74d7:0:b0:560:7938:dd65 with SMTP id d75a77b69052e-5607938de3amr67164691cf.1.1797845112130;
        Mon, 21 Dec 2026 01:25:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca754sm159966166b.20.2026.12.21.01.25.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:25:11 -0800 (PST)
Message-ID: <1c9c0474-806d-4d08-ac75-a54fc7f4f836@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:25:05 +0100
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
Subject: Re: [PATCH v16 61/70] arm64: dts: qcom: msm8996: add CPU cooling maps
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
 <20261219-cpr3-gfx-v16-61-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-61-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: a-tM0OistP24Hq1F_fCoRMUr3z8Qhj-O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX4SnB3W69iCTn
 3Z7e7KcXHFUrigw95qVJa4oDlgWM/W29ucXit7DTEOVvK50NjEFQYFRKiGmlgyWuO944oONiAHh
 HE9VONT32ODjp6ROx8gjFOROIDOL07o=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b28f079 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=6OmU5rNc_FhLBafAFuYA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: a-tM0OistP24Hq1F_fCoRMUr3z8Qhj-O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXzbiqNGdDL/io
 RiKHOzW+RlztBk8iHZL7KrOnW1/Et3QD9OWSkP3jOwGANl7rPVIih9cztut7o7XP06Ke99tmROG
 tPw+xnyWeHnzR2z80T1lWF1aC0ksbIoJRELJcV+E/jldfKgbSBddHatuJMb8k0f60VwhYwwaMRY
 U+z85TY1AorOA8bGEasBB+Od3S+im7cv6zYu0oubpDYBqxETet9fzZ8Z2MpgG9rOz584h6AGyjI
 CIgq9OzsiDiJ+DH+0Hkr9LhETkhGGor7E0IsduFHbzDk8Jq0ayef1pYD6uBqTtnTNXiopHialwp
 n9ZohA7gFTm+HKpyyGLv+mhaW/pcD2bMUPPRfro9QsnMPqh6CBG8Qr06tU2eOxgRFXbNbmqldnC
 LuuXNAMRivQ8a0+TSEBGnSO2KiZsbZVPLzAiPL+mZ1Ct48+UDNx15JTD/2FDgMcWVfuGw6zoXOK
 tEggYlWLo/W6u7FZ2+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The CPU thermal zones have passive trips but no cooling devices, so
> nothing slows the CPUs down and a sustained load on all cores runs the
> SoC into the critical trip and a thermal shutdown.
> 
> Add cooling maps throttling the cluster of each zone at its passive trip.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
