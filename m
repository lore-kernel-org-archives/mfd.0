Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679275;
	b=ZIotwyoQZM8jwPXLkwJFwwVbhMFHRXucxXKHN9aRuJetwwaNddXPUZ5s7XgmoXhoc8hh
	 Oroj/DBNFlKlpAxnYMPG5Syjx/BKTqcU5nXptm763lveS7FfkVvgeJhczEu+eWRgXSFzg
	 Lm90HiBT1g/SehH/hfskVVldlZa4xMHPFLV5ZDs6+S80q/suIwq7E8vKE3opDtu6w0kX6
	 vdToixJcn8GWvp2Rdk53s1Ttv1UXW51fzqhZ0AnAywuCL3VHwYbGg4O5AdbxbSlCJGJvL
	 TSBNWQjKSXgkm28SIGDaNT50cDk7SbhTdK/IeSdFQVUcG3FI/OXcRC1wtbh97YIYyXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=;
	b=Tws0MOuusUtMO+JjxWFbdW4nBwc/IvaVWujidDgKRD3xqd3H1mSeGB5wV0X0vOB03k4t
	 qPZTkR9tQKncjvPS5xhv0RIxYom7M81Jnx/JqB+lkoDzK/dZ0PdESwg3CKJ/7VLVVqx6p
	 fd1ea5IHLGYQsHxz2yZW+SQzobi+F/EVEQgynrGdMo/O2tLMQc1jvI6rQuzkhJTwMUtz6
	 RATaUCpUbnvrOWp+3a8blwmktz2UG+B8i/mN2I9jFQYPxOzF2wSvTlbs+vBM04K/0y9//
	 CMzgXhViPnukpeNiRUbAp8eskJm1Rn7Ox/U9Py3QLtl/iNpk7xQBQF/HWd1ZR71IDzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lWtlPF1K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZjyApIlt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D0E606A334
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D0E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lWtlPF1K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZjyApIlt
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6ufg5776262
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:21:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=; b=lWtlPF1KnCmW4w/m
	lqTVxvfMAl/yJOPvqNieLdCmHlRZcB0sCtVH0vyzx77ikkzCEOC5lB9uvoHUonvv
	9I/h0zZFYPTcTeKI/Rf5QCX3yMfyccAKvKcHG6TGTerSZeQfCSkTZqQvTqm2ul3u
	pxxT6PS7ce1WbqKX1ljBzDteiKPdwxeZnuESsieFYNdXAdkOhbQfe49KZlCTKaeP
	N/lbDfzsCtkpUvRVqX0g8rdiU0SAM6MeGWjfu+Af1ocRDxanOuqsa0ZcBoArGQFF
	CuJcx9Nke4iIr4yxOU2V0eBmFwPS0iBDSFnNRcBbsXGOSy+g6mAOTTGFK66kNBKc
	9oHmhw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes5b8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:21:13 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f1f1f2ecfso82318885a.3
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 03:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679273; x=1798284073; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=;
        b=ZjyApIltcZ9/mMAkn3iZcq/lWOb4qQXygxxRi3MnYH7J102oqAflReil9i9Ufnk3Yk
         pe9Ns1/MI/6yLJCMvS2SZbg4XBJBbbfstimOMko/XjwTDvu47XhM3DVwa9wWBo5dDfpU
         bOJJP64l6yQZF+dNAqtBGVdDGdf5FmJpLbexdYvLGoX/GhJjY6mG5+m+zTU3uP3SONnD
         +jR1DhwM1VBLwpQMvsy/lBPRmbAGR8RC53R5JGY5r6btIer6lHrEo4PC5IBG12Hra5hq
         by5JOg+7wDWRB3IwUuRwAkC7gB4TwlQRnbChqrKifE8lVhWqcVzjtokYIjcFRqZCoCqC
         jYzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679273; x=1798284073;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=;
        b=Y43iiGCGMmRidIDKaY+g7d7dKux8XlJYuhvLK+fKG7RiCmB57r2E4TCBaEqQO/YsF0
         gB5TdcSq0DWGOqtUlrsZt41NsYLIaQug6H88hd4pXoq09YySlmbJkSeEFudGYtPP8xqH
         3CRBLX48vK6qeYsdtwJly34wgrj0HfWFtmpla+IrP896kugg6ZVFv6aX4oUcr2qKPfQA
         m+MYsurQ+Qxbk+87L7RaCLaP0ScKHysg9eX5WHol9Du6R9ALSGI2+P3j4Q1/0KJ9SFAe
         rl95MabyRBlUwjU4GAmqDmgBER/G7PtS0IuoFqAcohdQxHbbcxYz5k737g3MUFM0vKZW
         ZjTw==
X-Forwarded-Encrypted: i=1; AL+hErHuZbzPV/VungEzSTA4r3sJjgylqujOYyA9KPcwTT/EB3Ymff4JBhiJV3+3Rn37xXFxF5A=@lists.linux.dev
X-Gm-Message-State: AB4q+uETpkd4oLd9VgA8TZrAm32SJUon28LnB+QO/vg1DG36WrOKv5p0
	2Hss6VXq2trMxeGd7C7+C3a/u09sPvbmCi4lnKEplRav9OzXF+FL4GFSS3yaPjAZwOj+WRYSDQc
	KJxdqDMSwUYTFyj7e+5rHEohWnOukR1d0tytgklu0P/4uwvMAVeOmYk0=
X-Gm-Gg: AZFdTZcdi7OCv07u1l4U52tuV1RCGIlLS+x2pXR3ESiLciMsctTj1bZKpw60wZsuWhr
	+iViodkcuaHnqKj11fw1lp0AI2UuQxzCyjpp87/VPQCOm/mn5oIiDQ5SkHlZazhRVNojC7sPOBO
	3sNsAvNiln+bEakexseqi5VqfeJJtGJ185dr3G0FB2mYEOoc2PSQ15NmKPTP2LV22ukdAmk+/zI
	locWXR10/J+OF/G3IqQZxMJc3k/XHXOBkrXTtOBw94MJHQN9v4bSAdcwtn3wp48aZ2CYECCrNGh
	evcObLX04TOwgGof/QqPZV34jcrCMKTiWaakqZSM/+fXLTRz+8kxjzRED715l1MtHXHNjywofdK
	mMPIk0MIh5f7BJGg6gk3YYIQWxKoWKLteIH1OxzSbK05iQvOe/G9j2GP28SgCXaoa2aSaIwtUW8
	Xn0N0cwA==
X-Received: by 2002:a05:620a:a996:10b0:94c:b6e3:da79 with SMTP id af79cd13be357-951d70c2667mr220956185a.0.1797679272856;
        Sat, 19 Dec 2026 03:21:12 -0800 (PST)
X-Received: by 2002:a05:620a:a996:10b0:94c:b6e3:da79 with SMTP id af79cd13be357-951d70c2667mr220951785a.0.1797679272370;
        Sat, 19 Dec 2026 03:21:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440391sm34062866b.3.2026.12.19.03.21.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:21:10 -0800 (PST)
Message-ID: <01330752-de5a-4a4a-80cc-eee784a79ada@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:21:06 +0100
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
Subject: Re: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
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
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
 <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
 <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: O9O3oVXkugPaX5ieX1xoEgzItIJ59ZRB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXx8bistQVZ+9m
 VcQXNup7hkfe4k3G3V4srt8t5c1znMXbUrVGvnOIEum8TeYSvbOlr1YGEyZT7WHeVnhFz84Q5+N
 wIRkbmh9A/wliU1Kojgqi5j59xE7CVQEQHok/lpdAKspZQaOFOiE21W4LHKVJYGlQvH0yPdcxGd
 gnMbo4r7eVDVgL/UujW+89wDJDgaQNOmZsTCQe0MNzonQpMTTNInZME9Obfozy8lW7HAe/hlrhB
 34g1EK5AJ3SHHWb3KGhlC1SV1vdGAlOK/9c43w43ufEX6juAghHYzQZkh5uVEHg9r8C15hBmEMl
 zsfwlBcyvkgC0iiC5Om71yotH+n1NcrSXif3G8sMqYr1UBeMJ+jWwYr7kXFRfyPPrCnx1xcWRuY
 sG+dLqH8tM4v5E+DRWSD8k43afO3yIxDTqFOZ6oHbLrPfftoywen7fUk05f7+pm570UvPoOHtez
 DiqMTL7k+26Z4q9Um+g==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b2668a9 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=hIxHOQqClWfih5GIPX0A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: O9O3oVXkugPaX5ieX1xoEgzItIJ59ZRB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX0RrTGGE+0Jb4
 8TfbWD842zhwacxbekGbj+E/1LpZOkq1XdqyXjb6tpfd3oKRuTXRspYGHDlXcqZ6Qms3X3wi5kT
 xa0x2Je8BX14HmxiBai31Qib1Q/6/0k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:19 PM, Dmitry Baryshkov wrote:
> On Sat, Dec 19, 2026 at 11:52:18AM +0100, Konrad Dybcio wrote:
>> On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
>>> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>>
>>> Drivers can read the SoC ID from SMEM, but not its version, even though
>>> some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
>>
>> I believe 3.0 is pre-relase and we can drop this
> 
> I didn't really care about v1/v2, but I don't remember if v3.0 was
> something used in wild or not.

I'm fairly sure it wasn't. Run through your devices and I'll run
through mine next week (or after Christmas?)

Konrad
