Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811589;
	b=vm07evbo09RbUww15+AdQEPmKJNaqmGOKvAeWaK98FoBCxBonmTXg60P4PURrHOjTYs6
	 crsnAFt+X7oxRMD48q6xaydAbwBCKrf0M2rAbtHZIj/CzIRH2YF6FO4iXOmPBsfNAjwQN
	 cD35aNeocjZTMGcFaIWVD9c9nGKo280pmGx/sR6HQqmpmCfgh4CFlhtR8TMmisjiqfmC3
	 7SZR0bkM6yeVtLT7/CGIha/H7EWKxCHoeflt9DCnx6FrLu5SnExI1l9IPCT5SzbH4NuWa
	 sfShNzSY9S2xxBAP3NbxQwKFjmJ4SSC7AmcrFhhkXh55RLXmlEm6tfOXqDbvsoKeDjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
	b=Eu8ZmeLaP24W5wYJ0Gezabus0jGciscfZEht+lno6wRwNdTh0Gpw1kAzSO0KX4W+c+4E
	 sCtUp4ZIsn3GzkCVBBz71dGh5ljZsjh5Cq04z8ixYZqb5wAPpoIh+nsGQQzmDHZOyRbMD
	 s+OyFlfE8k0TYTmU6Gmd6/BT8xFHVaPJXID1pNQ0ArXOGUzeDM34TtTdYiI/U9YDH7e+6
	 sFHx29odo6YR+JLvV/JDZgnD7aYePDUsJxTHJ7UDtBBM0TUlMDxW26GLpfJMiDe9Gnmai
	 S3s19tFuDYmZ6if56ZqEWfkWuNEMwHDfauJ5/zBbZ6ISwFqinTwyrHxq3moutPgHw2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKyYxW4N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dqY0MAlA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E67E606A334
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 00:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E67E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKyYxW4N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dqY0MAlA
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKLCMIg470233
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 00:06:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=a2BJaPYRT2s9TEr7hMywJXm1
	kr+W/Y4VjCKpa/guzQg=; b=UKyYxW4N5btyL/nlOso23LC450djxjvPnLNWFrTm
	wUB9bhsimEhrCLN6/Hm6zrzkAZhlmk3VW/rGp9eL6l4WAIgOPFk0bxfLELY12bgo
	cBZQjsCWzY+Ssq9fAbIEqU9tbo3Nrc9dfATnMO8hIihSQwwg85rYYjDY2Hyn114a
	4X9ckJQRyyk/HApqIEEgAq6FSMI+nkMypWAQIKiImvXPLoHNZzGkU5inx26dTmSR
	PflYuJ1u2nzmboY67kHmiFPUFQoNTlQuCdXM7zZEFCopDAKF9Ngw0fRI9ImHYkNU
	jUNuXERLrfVX9Vpj1peG93VoGMUPq3LyRvPrYpWkt/DJFw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj54434g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 00:06:23 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37beso1007929485a.1
        for <mfd@lists.linux.dev>; Sun, 20 Dec 2026 16:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797811582; x=1798416382; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
        b=dqY0MAlAiPq6HEupScRFQmahU4v+v8mKHlmWCK+uXmGwSlAWisgrKitHcq63AFPAx1
         0rpNKbr+m8i9K/EXFb179PObFcudnAhVH9PAWianpyZikQBneb5r3tGSK6pFg5YP9/H7
         lBMudlysHTBC0t1b0vf7N0qOgdxDSVojIf530LhN/qQv1LkMwTecJJkEaPNcwF0Kwu2g
         15yp6FW5cyCjcZF65CHWHb9slARNaMA+RG45T0pDIf1e2NgjRZ0p/xooKZag0nq40Zaj
         QJ8x9RS6ybZ0mnjKTyGOgKsWQ/iS/eYmkgroTxQOEzMBJ9ejGXaHwUKx9sx03KnF0PrF
         q1ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811582; x=1798416382;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
        b=QxOZ8ff0ELGRaD/JCtGHDky8ndxCRgjhMUkUit2v8OW2JPi5rSp5HLT4ERzUs6qDCY
         39C2i9OdjLIpkJR0tx1T1EmyztRx+coyHFn42737d3112fkCQCJv5wqMiJE1qE84xK78
         4fAcACvY3f7SUdJQkBbK1a0nL84gzy59gU3RfZYHhKYHtzXrTeZySHD/91QVD9E3RLVD
         lC7oUr2+BiLzYHFvuTVjKMXRiA8fncahLp1NNKpj32VvTN9KXK/oPADQR7zDdXjzZuyi
         0S9+UfcXhKLfmGpsVJwul24jDra7VTDHtAV4LeqsP+1ogKLhzNBtTpYMzuUqYcn/2ydr
         S5aw==
X-Forwarded-Encrypted: i=1; AL+hErH91Olga1i2Poa8hfQBdco3vXJxyYDAbemhtX940a8V3eCflYzIgl39dWnVyOf/yUW3bq4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEs5owrNHSMVyN4KuEQdjAvld+vkz76dXUzMIPa6Yj9vpWq/bmk
	UAi4G7kvMRHV4dzoNv0PIP2Y8sdXlzLEgtECrRp0+Ley6aDf9X7FyPgX5zfYsviN/0oR/j7dr4g
	5NmFzQYaeKsAjpLMeGjJR2gZiGVf+aju6QyyrfuAsu5PxFHwidVkHeF0=
X-Gm-Gg: AZFdTZcspce+rlka0Nn4Bp+tOBkKtNWxflrGzbxxk1cEvDM6Yqv+cDuT2xeoQqG/9eA
	CwB8Jch8gbxr1MzKvg6TGGROycNrqd6dept5cRi4Cm/b/99XaDAc/6EyVSqOvfwULPk8wbjguGl
	KdqJjWIbzIKudtrj3XZ2tcqqJJR+/bWrDpEehXDtcfh7RtcN+2zjFoWe4bzOPNOp2c4s86suWaZ
	mn2AlQlWDs2eR2yufGRzzRq8SCd4SmrUInFsRG9LrRkbLao0jzwKaCLnu5+55JfKH1t2roRmQYN
	Tng8orXFYsvoQr483d0VAtyJ8Z9egsjlm31BicSKY5ifTdkS2NySkkagF9fjsyB0zrj1VBgmeLx
	clsRjxDoGE/cYaI+tAV7VHUidWNHrOuJUq3Py53aUcMVKBGxY4MTQ3qeUURyZ7+DPNVzGEP3JB8
	V+vDCVi42WLF/aUgz4SRgjIx8+Vg2RCTd5on79/N36b6kXK3MI7x0FZE68664Kq1OD4lgziBc8
X-Received: by 2002:a05:620a:4002:b0:93f:3120:6c82 with SMTP id af79cd13be357-951de57ebd9mr917167885a.78.1797811582309;
        Sun, 20 Dec 2026 16:06:22 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:93f:3120:6c82 with SMTP id af79cd13be357-951de57ebd9mr917162385a.78.1797811581692;
        Sun, 20 Dec 2026 16:06:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e941sm15398261fa.23.2026.12.20.16.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:06:20 -0800 (PST)
Date: Mon, 21 Dec 2026 02:06:18 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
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
        Liam Girdwood <lgirdwood@gmail.com>,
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
        Krzysztof Kozlowski <krzk@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v16 00/70] Qualcomm CPR3/CPR4/CPRh support for MSM8996,
 MSM8998 and SDM630/660
Message-ID: <4nopnh44tqeb4s54vmlfsghm5omzldxc24snswqdywqvq6bnop@66rvxpm6u7ho>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <414f2a1d-e443-4b10-bee6-24e6305eb17c@sirena.org.uk>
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
In-Reply-To: <414f2a1d-e443-4b10-bee6-24e6305eb17c@sirena.org.uk>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwMCBTYWx0ZWRfX4jCq9LFivicr
 q0AUyBCysHWpWD3oV4MhjeeISq6nchMuwDEYXly92wsrLainhQqFLrUNrXeWBCVTdll5D+TmieW
 ZQ1YPXiVY4DYFEH5ZDlH1CdGUNzTLoxTW/71biWi/mx6DHxq2EmnpTXK9A6ttNEl8AXLxj2tMB5
 mSFHOlpnVK0ltn6z4wyckDUSL8UQROiH7zR6j6P2UfUUKANvZJfG8LD4796uOFMiWNWv4qiSHqz
 /URSNJnN/ieOV6fl49dsHIXkRfJe4sYvNYFY4ee3Ycnhjw1b1RhlN2WAb6NmThOBNBLL5N8x+RN
 xWgimavcvwJo/GrlZ7Xqb/qcgU9RdXh8nCNPya4wFeU6zmm2oJ1eOoqE4U4BYHtcrilXM8jjn7t
 suZwK49ZqVeVTl/LCvi4G/T8zeuqSME5GFyAwdZRWJ8i1tevj1JZvjAgRMJNdcqkVTJ4BeasPn3
 O+U4dfociZLzOh257dw==
X-Proofpoint-ORIG-GUID: cpkMC0N-ux8JRAB2FifnsbGEz05uGiw_
X-Proofpoint-GUID: cpkMC0N-ux8JRAB2FifnsbGEz05uGiw_
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b286d7f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=_9tNHBskTWTUD-rCyrkA:9
 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwMCBTYWx0ZWRfX9Ma8F/Irj8U8
 ZzqA/ppfVMuap/qLkehmKnjwV0bDYg7rSDhu9L4symdYTUOrkxljBh/IS+gX2cWZ/GdGrH5awg9
 SK+D3W2IxE/DSiDhJFSt9jhOJOkNUds=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210000

On Sun, Dec 20, 2026 at 12:42:56PM +0000, Mark Brown wrote:
> On Sat, Dec 19, 2026 at 01:11:26AM +0200, Dmitry Baryshkov via B4 Relay wrote:
> > The CPU and GPU rails of MSM8996, MSM8998 and SDM630/660 are factory
> > characterised, but upstream ignores those fuses. The rails run at
> > board-fixed voltages chosen to be safe for the worst part, or, on
> > MSM8998 and SDM630/660, the CPUs never leave the frequency the
> > bootloader left, because nothing programs the OSM and the CPRh it
> 
> You sent another v16 about 10 minutes before this one?

My machine crashed while sending and I didn't notice that the first part
went to the list. SOrry for the double-spamming.

-- 
With best wishes
Dmitry
