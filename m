Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563036;
	b=NjwwsFUPgKrtCYymZ62A4/+Wx4QyAxshpY8QotYV+BkfatinyRpmkCDlBVfFqTA2ohUO
	 pwgVxle5i1W1dTUzgBPJ8zBwOIqA9+wQ/xvdKZyw4sxlqtyOW1z+3LEMkUA8RqtfWJdrE
	 eQTFdaeggCp6Iu3prpRs7LOd9UZhYB83snBuuRUbpqtw/gcG/nf9KekThM33eZXVXFgIq
	 NXJl3SB5SXuSLAvG71m2+6x7tikm1HIxByKhbGb/lqt6H9hH2KDy1+uQeJVeFCxdOKNZX
	 YkM075dQz4XeuUHI92KJIHFt7Y9iiNSE+SlBsF3NJGYtr0XM7xj5RqyOPVqxRHuRtYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563036;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nY83SnPD2qv2q1XO5McOE9406lYOsh2yIzBOk4lDjyM=;
	b=PKXqb8Uqv3LlMLLxj3dRd8AtgdpiJ+ydOEvO5J59alsJQgOtxWo19kFSmlo09WQ67G3O
	 UfBi4bJ6oo882UIipyd5W5zcXgYmQW9n+jd3BjxnA3EJtTcVDJyPC+03TQl7tONuP4Sk+
	 sWCam8jdx83JLKoRlY4P36nGDqvizRZorOIplkBGnBoRsi6ICd3rfjA3aypRTSk9aBiRo
	 XEkx+ACdPH1h/mNqCjRYhua++fPL/PgwgyD5L/DP4MvdkIMNM83kUa7YqTEQSU2PYqFdU
	 XrFa9uteTfL0hLc3434I/F9v4KcxSS7LMsclNVaaftAmiD/h8TjrmEsEYCkuxdEk5Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpJlNciA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NX36i0F+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B77606A68E
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 03:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B77606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpJlNciA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NX36i0F+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu6NL3033274
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 03:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nY83SnPD2qv2q1XO5McOE940
	6lYOsh2yIzBOk4lDjyM=; b=EpJlNciAfs7/5SzdJO0GCJnwxM2+vVWzQF7NH6bE
	qMpBn3W840Y3lPp7/vLsyF1fhwWN0d5waq+crw46ui8RFM5+mc3X2/Eum7NRJV8w
	QI4cqavJ10T1XpWfmMtm+iYxe3YXPzv/c+2mJFvtr/c1fSwhcJ8BMNLl1y98ip1W
	Yzmg9+tnyULnCDhaAZO0mWpV7+homD3o7oGuvy+0ClTFo3ptCSevQLmdnR6K7dZW
	UScof6tgy86jlxjSquSpp5avN4NESbysQmGj9MoxZrIO/S7zjY0BQUXi+lTXfAfa
	K2ccMsUG0XBuq3rWnjnMSaSH1S+IR2ZPy3fGlYslp+6t7A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvem36y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 03:03:55 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f1f2fafeaso228425085a.2
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 19:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797563033; x=1798167833; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nY83SnPD2qv2q1XO5McOE9406lYOsh2yIzBOk4lDjyM=;
        b=NX36i0F+6TOlczS9cACIeZdKvyhhJIjcPOEkcCs6quk15a8Tjql822+AgqTweM/bXK
         Inw+obR4BwVrAy2vvbJrFpdhrqkc1E5puFrBY+36sbk3ZosGbCu6e0UwqOpKeScjceVl
         FgSvVIUHJ+9ZuQTTcbvo6czG73UvtmSfK2aJJTOESNrp+GuxCs9mZQ9fL1DFmFDxT622
         eKwSSZycR6Mb8D7vlPhIY3GQrWZbpdJECwZNNdck9fJJq4i/Z42v+qvfttik2Cxl54Af
         LvjGrSOCIJJeSFvlLwDc/chuImLapwHUaSl0BQfO8X7FeI+GzrgU6X70R+W4H4xVmsrr
         eaEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563033; x=1798167833;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nY83SnPD2qv2q1XO5McOE9406lYOsh2yIzBOk4lDjyM=;
        b=w+FJewMIUbFZwl1Y6VBQHCLH2U5DL/cCQW07hu+AmtXjXyJY80CSQXYb2CPuYIw4yY
         nT2RZLCbDX4OWVSbexTN0QjIoi72ZfMsCyIGuuGSlb3qKO/+fLpI998Qqu2A/CbXpC3g
         0cDrMGeZWKjlo+J+U095xAKSYNciEH94kayQupQNpDrM0l1LMJ9mX320zWUfSwbtGIgz
         THHpkBtuurgHvypYPIFk0lekY6LKnaq6mzb4AxQ0VYrUFtsp+LqvxuVAHUXG4DJumG+J
         pbfw/mHrdtul2UqJl1+gMovVNfvPT8oGbtEHkbgCBz6nfxbVv178+YR6ctCdnPczghXw
         TW2Q==
X-Forwarded-Encrypted: i=1; AL+hErFj1mYXfZdg9kkTnJLR0WJa15SOTV1rGgt77Gk+zzi4fZKD9uTESELZZtOHJjYMY6BjPNs=@lists.linux.dev
X-Gm-Message-State: AB4q+uHH/eq36ei2F0qoivRCbkd6OME9frGzl8szsCC0pQlQPGkzmiQa
	6SXYrwuev6Li5YLFcLmVsa2UJepbe8IYKCYT01zVxjjDJwmfOXYigCuV9mjles356XoLOw1W2el
	NEZF6Lbc4LMpusfkhhJrL401oE0BzMzTTpFiqTd0kNfvoTEmusjS0Aak=
X-Gm-Gg: AZFdTZdPD7QLEvpzlc1jQ5svA0AHf8ocuh8nw8wCTLUA5FzhJTKJ6777ArVM3XUqqJ5
	2A8/G/0BzLNlR2lUjYewhcPLo7pyIhk5sGiYUQUGuvk7QjICWACncjw0JszZgLQAT8lZDg9Y4PW
	KbWgTtu1tujxlpm/OwfB1JbYrqIHx93MKnBo5Fo5DjZzbOWfgJil2Xr0+bN9oWcJBVv1ikeeyZC
	23Osd027pFwXy651s22wc/y/SFIZYYXtMyFXfmKllYho5axqtzR7MW/EnV28MVDkVCobuZ9+etI
	undUyOiLb4j/NQ45Q8y8AjSXgq1A56FFRN/qSu+31i9G+IufzXJ8vywTnEDfwf9vKUMxrXVDOs+
	VTMdGdSMP5j3iEIx07C15c6uIYuBjETgvvt6DRy2JBN91pn5FguvuOBfCw17cGvbwvmedqiil3c
	n4AMAd8kru0hVec8w/fVv/Q5mhfL2drwKJ0TBHx3WJw0rZ1qI7TZt1RP+qZ6+wk+ZA8N5mt60N
X-Received: by 2002:a05:620a:4809:b0:94a:d07d:2503 with SMTP id af79cd13be357-9504dec2688mr201770785a.59.1797563033596;
        Thu, 17 Dec 2026 19:03:53 -0800 (PST)
X-Received: by 2002:a05:620a:4809:b0:94a:d07d:2503 with SMTP id af79cd13be357-9504dec2688mr201765885a.59.1797563033133;
        Thu, 17 Dec 2026 19:03:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dbaaa579sm16232581fa.4.2026.12.17.19.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:03:50 -0800 (PST)
Date: Fri, 18 Dec 2026 05:03:47 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit
 restarts to ten per second
Message-ID: <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
 <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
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
In-Reply-To: <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfXyqIoXSZ/6Q7t
 lMec3Q/i9vi/wgedbw4TttIj7QYYCkuKgBhA8fwrwr0zT68bqhRlW9PjWGJ7+oeCUFlxgwfMXgV
 tnlKth+71WrDEa6BbE+RKdeckLSzHp4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfXw4jXDXRsnkrB
 cQXWhGQ/hKuX/gKYPcRHIKFirKdBasc4o/8X0xvbKHU5SqpBgsgQKjqe7y40Irn5uhFh8w63ZTm
 nUmM+IH1nD1lfAdHeqSG1c3z7ykHZDT0YF0wBk1p6KyLryt6hcI32FQPvbTOJuwc9kAD2N45Rfd
 6zJ2t/M2NoM2mAMLzdjQDTKlCNL9ONxZczW1f3fctNlCswE0DwOw3oKUlE+KaF+jKuRX2F5XPM5
 kxIT2kUNOK6+nhcFJu2zI2tDaUQ3nPP2ZbLZIhY6UZ1GaAaXR81UrmiwqM47p/uPreRrTDnl2eS
 wavS3mKQAxi3b2DPuIYZ665A2vjX1c6MIgEZAziTEJ2lBuHf8bzhCtVd0uE1IUgqTaQuV3NTPc/
 J0LupaBlGQJ0M1Gie0spsjQdEDLmJOM+pRIqCryNJnLzfABE1nG/JVl6AJcRrZ9fREr9KjhFk7W
 YT6ojtZKtQqq3SSPWug==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b24a29b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=_Ve3lMYfJlmxjfdNtfMA:9
 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: KeQQTg-3nFqNW-WQjgymqLgp7P2Gj_pe
X-Proofpoint-ORIG-GUID: KeQQTg-3nFqNW-WQjgymqLgp7P2Gj_pe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180011

On Thu, Dec 17, 2026 at 12:51:39PM +0000, Mark Brown wrote:
> On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> > The short-circuit handler is meant to restart the module up to ten
> > times within a second and keep the outputs off after that. However the
> > window start is moved to the time of every fault, so the handler only
> > looks at the gap since the previous fault: occasional faults coming
> > less than a second apart, e.g. one every 0.8s, never reset the counter
> > and eventually turn the outputs off for good. On top of that the limit
> > is checked with a '>' before the counter is incremented, allowing
> > eleven restarts.
> > 
> > Start the window at the first fault only and stop at ten restarts.
> 
> This looks like a random fix that's mixed in with this series for some
> reason, is there a dependency I'm missing?

Sorry for the confusion. The LCDB is used by this panel and it was a
part of the series. You merged the version from v2, but later I checked
the Sashiko comment and implemented the fix. I have been testing it with
this panel, so for me it was easier to post it as a part of the series.
If you prefer, I can send it separately.

-- 
With best wishes
Dmitry
